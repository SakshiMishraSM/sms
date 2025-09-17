import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sms/app_manager/common/my_text_theme.dart';
import '../../../../app_manager/utils/app_color.dart';
import '../../../../core/value/dimension.dart';
import '../../../../data_modal/dashboard_models.dart';
import '../../widgets/stats_card.dart';

class TeacherDashboardContent extends StatelessWidget {
  final DashboardStatsModel stats;
  final List<NoticeModel> notices;
  final List<EventModel> events;
  final List<ComplaintModel> complaints;

  const TeacherDashboardContent({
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
        // Teacher-specific stats
        _buildTeacherStats(),

        Spacing.h(24),

        // Class management
        _buildClassManagement(),

        Spacing.h(24),

        // Quick actions
        _buildQuickActions(),
      ],
    );
  }

  Widget _buildTeacherStats() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Teaching Overview',
          style: MyTextTheme.largeBCB.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'My Classes',
                value: '${stats.totalClasses ?? 0}',
                icon: Icons.class_rounded,
                color: AppColor.primaryColor,
                subtitle: 'Active classes',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Students',
                value: '${stats.totalStudents ?? 0}',
                icon: Icons.people_rounded,
                color: AppColor.successColor,
                subtitle: 'Total students',
              ),
            ),
          ],
        ),
        Spacing.h(16),
        Row(
          children: [
            Expanded(
              child: StatsCard(
                title: 'Events',
                value: '${stats.totalEvents ?? 0}',
                icon: Icons.event_rounded,
                color: AppColor.infoColor,
                subtitle: 'Upcoming',
              ),
            ),
            Spacing.w(16),
            Expanded(
              child: StatsCard(
                title: 'Notices',
                value: '${notices.length}',
                icon: Icons.notifications_rounded,
                color: AppColor.warningColor,
                subtitle: 'Recent',
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildClassManagement() {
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
                Icons.school_rounded,
                color: AppColor.primaryColor,
                size: 24.w,
              ),
              Spacing.w(12),
              Text(
                'Class Management',
                style: MyTextTheme.largeBCB.copyWith(
                  color: AppColor.textPrimary,
                ),
              ),
            ],
          ),

          Spacing.h(16),

          // Class stats
          Row(
            children: [
              _buildClassItem(
                'Total Classes',
                '${stats.totalClasses ?? 0}',
                AppColor.primaryColor,
                Icons.class_rounded,
              ),
              Spacing.w(16),
              _buildClassItem(
                'Students',
                '${stats.totalStudents ?? 0}',
                AppColor.successColor,
                Icons.people_rounded,
              ),
              Spacing.w(16),
              _buildClassItem(
                'Attendance',
                '${stats.attendancePercentage ?? 0}%',
                AppColor.infoColor,
                Icons.check_circle_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildClassItem(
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
          itemCount: _getTeacherActions().length,
          itemBuilder: (context, index) {
            final action = _getTeacherActions()[index];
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

  List<Map<String, dynamic>> _getTeacherActions() {
    return [
      {
        'title': 'Take Attendance',
        'icon': Icons.checklist_rounded,
        'color': AppColor.primaryColor,
        'onTap': () {},
      },
      {
        'title': 'View Timetable',
        'icon': Icons.schedule_rounded,
        'color': AppColor.successColor,
        'onTap': () {},
      },
      {
        'title': 'Grade Students',
        'icon': Icons.grade_rounded,
        'color': AppColor.infoColor,
        'onTap': () {},
      },
      {
        'title': 'Assign Homework',
        'icon': Icons.assignment_rounded,
        'color': AppColor.warningColor,
        'onTap': () {},
      },
      {
        'title': 'View Reports',
        'icon': Icons.analytics_rounded,
        'color': AppColor.secondaryColor,
        'onTap': () {},
      },
      {
        'title': 'Communicate',
        'icon': Icons.message_rounded,
        'color': AppColor.errorColor,
        'onTap': () {},
      },
    ];
  }
}
