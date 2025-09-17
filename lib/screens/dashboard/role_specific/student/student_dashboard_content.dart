import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:sms/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../core/routes/app_routes.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../widgets/stats_card.dart';

class StudentDashboardContent extends StatelessWidget {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const StudentDashboardContent({
    super.key,
    required this.stats,
    required this.notices,
    required this.events,
    required this.complaints,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Student-specific stats
        _buildStudentStats(),

        Spacing.h(24),

        // Fees summary
        _buildFeesSummary(),

        Spacing.h(24),

        // Quick actions
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildStudentStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'My Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Attendance',
                value: '${stats.attendancePercentage ?? 0}%',
                icon: Icons.check_circle_rounded,
                color: AppColor.successColor,
                subtitle: 'This month',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Events',
                value: '${stats.totalEvents ?? 0}',
                icon: Icons.event_rounded,
                color: AppColor.infoColor,
                subtitle: 'Upcoming',
              ),
            ),
          ],
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Complaints',
                value: '${complaints.length}',
                icon: Icons.report_problem_rounded,
                color: AppColor.warningColor,
                subtitle: 'Total submitted',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Notices',
                value: '${notices.length}',
                icon: Icons.notifications_rounded,
                color: AppColor.primaryColor,
                subtitle: 'Unread',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFeesSummary() {
    if (stats.totalFees == null) return const SizedBox.shrink();

    return Container(
      padding: AppPaddings.all(20),
      decoration: BoxDecoration(
        color: AppColor.surfaceColor,
        borderRadius: AppRadius.all(16),
        boxShadow: [
          BoxShadow(
            color: AppColor.shadowColor,
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.payment_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Fees Summary',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Fees breakdown
          Row(
            children: [
              _buildFeesItem(
                'Total Fees',
                '₹${stats.totalFees ?? 0}',
                AppColor.textSecondary,
                Icons.account_balance_wallet_rounded,
              ),
              Spacing.w(16),
              _buildFeesItem(
                'Paid',
                '₹${stats.paidFees ?? 0}',
                AppColor.successColor,
                Icons.check_circle_rounded,
              ),
              Spacing.w(16),
              _buildFeesItem(
                'Pending',
                '₹${stats.pendingFees ?? 0}',
                AppColor.warningColor,
                Icons.pending_rounded,
              ),
            ],
          ),

          Spacing.h(16),

          // Progress bar
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Payment Progress',
                    style: MyTextTheme.mediumBCN.copyWith(
                      color: AppColor.textSecondary,
                    ),
                  ),
                  Text(
                    '${((stats.paidFees ?? 0) / (stats.totalFees ?? 1) * 100).toInt()}%',
                    style: MyTextTheme.mediumBCB.copyWith(
                      color: AppColor.primaryColor,
                    ),
                  ),
                ],
              ),
              Spacing.h(8),
              Container(
                height: 8.h,
                decoration: BoxDecoration(
                  color: AppColor.borderColor,
                  borderRadius: AppRadius.all(4),
                ),
                child: FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: (stats.paidFees ?? 0) / (stats.totalFees ?? 1),
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColor.primaryColor,
                      borderRadius: AppRadius.all(4),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeesItem(
    String title,
    String value,
    Color color,
    IconData icon,
  ) {
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: color, size: 20.w),
          Spacing.h(8),
          Text(
            title,
            style: MyTextTheme.smallBCN.copyWith(color: AppColor.textSecondary),
          ),
          Spacing.h(4),
          Text(value, style: MyTextTheme.mediumBCB.copyWith(color: color)),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Actions',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16.w,
            mainAxisSpacing: 16.h,
            childAspectRatio: 1.2,
          ),
          itemCount: _getStudentActions().length,
          itemBuilder: (context, index) {
            final action = _getStudentActions()[index];
            return _buildActionCard(
              action['title'],
              action['icon'],
              action['color'],
              action['onTap'],
            );
          },
        ),
      ],
    );
  }

  Widget _buildActionCard(
    String title,
    IconData icon,
    Color color,
    VoidCallback? onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: AppPaddings.all(16),
        decoration: BoxDecoration(
          color: AppColor.surfaceColor,
          borderRadius: AppRadius.all(12),
          border: Border.all(color: color.withOpacity(0.3), width: 1),
          boxShadow: [
            BoxShadow(
              color: AppColor.shadowColor,
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32.w),
            Spacing.h(8),
            Text(
              title,
              style: MyTextTheme.mediumBCB.copyWith(
                color: AppColor.textPrimary,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  List<Map<String, dynamic>> _getStudentActions() {
    return [
      {
        'title': 'View Profile',
        'icon': Icons.person_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentProfile),
      },
      {
        'title': 'Check Attendance',
        'icon': Icons.checklist_rounded,
        'color': AppColor.successColor,
        'onTap': () => Get.toNamed(AppRoutes.studentAttendance),
      },
      {
        'title': 'View Timetable',
        'icon': Icons.schedule_rounded,
        'color': AppColor.infoColor,
        'onTap': () => Get.toNamed(AppRoutes.studentTimetable),
      },
      {
        'title': 'Pay Fees',
        'icon': Icons.payment_rounded,
        'color': AppColor.warningColor,
        'onTap': () {},
      },
      {
        'title': 'Submit Complaint',
        'icon': Icons.report_problem_rounded,
        'color': AppColor.errorColor,
        'onTap': () {},
      },
      {
        'title': 'View Reports',
        'icon': Icons.analytics_rounded,
        'color': AppColor.secondaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentExamResult),
      },
      {
        'title': 'My Homework',
        'icon': Icons.assignment_rounded,
        'color': AppColor.primaryColor,
        'onTap': () => Get.toNamed(AppRoutes.studentHomework),
      },
      {
        'title': 'Exam Date Sheet',
        'icon': Icons.calendar_today_rounded,
        'color': AppColor.infoColor,
        'onTap': () => Get.toNamed(AppRoutes.studentExamDateSheet),
      },
    ];
  }
}
