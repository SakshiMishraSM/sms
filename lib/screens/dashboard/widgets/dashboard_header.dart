import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sms/app_manager/common/my_text_theme.dart';
import '../../../app_manager/utils/app_color.dart';
import '../../../core/value/dimension.dart';

class DashboardHeader extends StatelessWidget {
  final String title;
  final String welcomeMessage;
  final String currentDate;
  final String currentTime;
  final VoidCallback? onNotificationTap;
  final VoidCallback? onMenuTap;

  const DashboardHeader({
    super.key,
    required this.title,
    required this.welcomeMessage,
    required this.currentDate,
    required this.currentTime,
    this.onNotificationTap,
    this.onMenuTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: AppPaddings.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: AppColor.primaryGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: AppRadius.only(bottomLeft: 24, bottomRight: 24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Top row with menu, title and notification
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Menu button
              GestureDetector(
                onTap: onMenuTap,
                child: Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Icon(
                    Icons.menu_rounded,
                    color: Colors.white,
                    size: 24.w,
                  ),
                ),
              ),

              // Title with icon
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            style: MyTextTheme.veryLargeBCB.copyWith(
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                          Spacing.h(4),
                          Text(
                            welcomeMessage,
                            style: MyTextTheme.mediumBCN.copyWith(
                              color: Colors.white.withOpacity(0.9),
                            ),
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.ellipsis,
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Notification button
              GestureDetector(
                onTap: onNotificationTap,
                child: Container(
                  padding: AppPaddings.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: AppRadius.all(12),
                  ),
                  child: Icon(
                    Icons.notifications_rounded,
                    color: Colors.white,
                    size: 24.w,
                  ),
                ),
              ),
            ],
          ),

          Spacing.h(24),

          // Date and time row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentDate,
                      style: MyTextTheme.mediumBCB.copyWith(
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                    Spacing.h(4),
                    Text(
                      currentTime,
                      style: MyTextTheme.mediumBCN.copyWith(
                        color: Colors.white.withOpacity(0.8),
                      ),
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                    ),
                  ],
                ),
              ),
              Container(
                padding: AppPaddings.symmetric(h: 16, v: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  borderRadius: AppRadius.all(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.schedule_rounded,
                      color: Colors.white,
                      size: 16.w,
                    ),
                    Spacing.w(8),
                    Text(
                      'Live',
                      style: MyTextTheme.smallBCB.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
