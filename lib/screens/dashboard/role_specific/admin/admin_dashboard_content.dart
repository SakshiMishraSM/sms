import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sms/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../widgets/stats_card.dart';

class AdminDashboardContent extends StatelessWidget {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const AdminDashboardContent({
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
        // Admin overview stats
        _buildAdminStats(),

        Spacing.h(24),

        // System overview
        _buildSystemOverview(),

        Spacing.h(24),

        // Quick actions
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildAdminStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'System Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Total Students',
                value: '${stats.totalStudents ?? 0}',
                icon: Icons.people_rounded,
                color: AppColor.primaryColor,
                subtitle: 'Enrolled',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Teachers',
                value: '${stats.totalTeachers ?? 0}',
                icon: Icons.person_rounded,
                color: AppColor.successColor,
                subtitle: 'Active',
              ),
            ),
          ],
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Classes',
                value: '${stats.totalClasses ?? 0}',
                icon: Icons.class_rounded,
                color: AppColor.infoColor,
                subtitle: 'Total classes',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Events',
                value: '${stats.totalEvents ?? 0}',
                icon: Icons.event_rounded,
                color: AppColor.warningColor,
                subtitle: 'Scheduled',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildSystemOverview() {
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
                Icons.admin_panel_settings_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'System Management',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // System stats
          Row(
            children: [
              _buildSystemItem(
                'Attendance',
                '${stats.attendancePercentage ?? 0}%',
                AppColor.successColor,
                Icons.check_circle_rounded,
              ),
              Spacing.w(16),
              _buildSystemItem(
                'Complaints',
                '${stats.pendingComplaints ?? 0}',
                AppColor.warningColor,
                Icons.report_problem_rounded,
              ),
              Spacing.w(16),
              _buildSystemItem(
                'Notices',
                '${notices.length}',
                AppColor.infoColor,
                Icons.notifications_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSystemItem(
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
          itemCount: _getAdminActions().length,
          itemBuilder: (context, index) {
            final action = _getAdminActions()[index];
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

  List<Map<String, dynamic>> _getAdminActions() {
    return [
      {
        'title': 'Manage Users',
        'icon': Icons.people_rounded,
        'color': AppColor.primaryColor,
        'onTap': () {},
      },
      {
        'title': 'System Settings',
        'icon': Icons.settings_rounded,
        'color': AppColor.successColor,
        'onTap': () {},
      },
      {
        'title': 'View Reports',
        'icon': Icons.analytics_rounded,
        'color': AppColor.infoColor,
        'onTap': () {},
      },
      {
        'title': 'Manage Classes',
        'icon': Icons.class_rounded,
        'color': AppColor.warningColor,
        'onTap': () {},
      },
      {
        'title': 'Create Notice',
        'icon': Icons.notifications_rounded,
        'color': AppColor.secondaryColor,
        'onTap': () {},
      },
      {
        'title': 'Backup Data',
        'icon': Icons.backup_rounded,
        'color': AppColor.errorColor,
        'onTap': () {},
      },
    ];
  }
}
