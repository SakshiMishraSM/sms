import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sms/core/base/baseController.dart';
import '../../app_manager/user_data.dart';
import '../../data_modal/dashboard_models.dart';
import '../../core/role/role_manager.dart';
import 'dashboard_service.dart';

class DashboardController extends BaseController {
  final DashboardService _dashboardService = DashboardService();

  // Observable variables
  var notices = <NoticeModel>[].obs;
  var events = <EventModel>[].obs;
  var complaints = <ComplaintModel>[].obs;
  var dashboardStats = DashboardStatsModel().obs;
  var selectedRole = UserRole.STUDENT.obs;
  var scaffoldKey = GlobalKey<ScaffoldState>().obs;

  @override
  void onInit() {
    super.onInit();
    selectedRole.value = RoleManager.getCurrentRole() ?? UserRole.STUDENT;
    selectedRoleData();
  }

  selectedRoleData() {
    if (selectedRole.value == UserRole.HR) {
      hrDashboardData();
    } else {
      loadDashboardData();
    }
  }

  hrDashboardData() async {
    setLoadingState(true);
    try {
      await Future.wait([
        loadLeaves(),
        loadEvents(),
        loadNotices(),
        loadDashboardStats(),
      ]);
    } catch (e) {
      print('Error loading dashboard data: $e');
    } finally {
      setLoadingState(false);
    }
  }

  /// Load all dashboard data
  Future<void> loadDashboardData() async {
    setLoadingState(true);
    try {
      await Future.wait([
        loadNotices(),
        loadEvents(),
        loadComplaints(),
        loadDashboardStats(),
      ]);
    } catch (e) {
    } finally {
      setLoadingState(false);
    }
  }

  /// Load notices
  Future<void> loadNotices() async {
    try {
      final noticesList = await _dashboardService.getAllNotices();
      notices.value = noticesList;
      update();
    } catch (e) {
      print('Error loading notices: $e');
    }
  }

  /// Load events
  Future<void> loadEvents() async {
    try {
      final eventsList = await _dashboardService.getAllEvents();
      events.value = eventsList;
      update();
    } catch (e) {
      print('Error loading events: $e');
    }
  }

  /// Load complaints based on user role
  Future<void> loadComplaints() async {
    try {
      final userData = UserData().getLoginData;
      if (userData.studentId != null) {
        final complaintsList = await _dashboardService.getComplaintsByStudentId(
          userData.studentId!,
        );
        complaints.value = complaintsList;
        update();
      }
    } catch (e) {
      print('Error loading complaints: $e');
    }
  }

  /// Load dashboard statistics
  Future<void> loadDashboardStats() async {
    try {
      final stats = await _dashboardService.getDashboardStats();
      dashboardStats.value = stats;
      update();
    } catch (e) {
      print('Error loading dashboard stats: $e');
    }
  }

  /// Refresh dashboard data
  Future<void> refreshDashboard() async {
    await loadDashboardData();
  }

  /// Get role-specific dashboard title
  String getRoleTitle() {
    return RoleManager.getRoleDashboardTitle(selectedRole.value);
  }

  /// Get role-specific welcome message
  String getWelcomeMessage() {
    return RoleManager.getRoleWelcomeMessage(selectedRole.value);
  }

  /// Get current date and time
  String getCurrentDate() {
    final now = DateTime.now();
    final weekdays = [
      'Monday',
      'Tuesday',
      'Wednesday',
      'Thursday',
      'Friday',
      'Saturday',
      'Sunday',
    ];
    final months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return '${weekdays[now.weekday - 1]}, ${months[now.month - 1]} ${now.day}, ${now.year}';
  }

  String getCurrentTime() {
    final now = DateTime.now();
    final hour = now.hour > 12 ? now.hour - 12 : now.hour;
    final minute = now.minute.toString().padLeft(2, '0');
    final period = now.hour >= 12 ? 'PM' : 'AM';

    return '$hour:$minute $period';
  }

  final RxList<LeaveModel> leaves = <LeaveModel>[].obs;

  // Leave statistics
  final RxInt pendingLeavesCount = 0.obs;
  final RxInt approvedLeavesCount = 0.obs;
  final RxInt rejectedLeavesCount = 0.obs;

  /// Load all teacher leaves
  Future<void> loadLeaves() async {
    try {
      final leavesList = await _dashboardService.getAllTeacherLeaves();
      leaves.assignAll(leavesList);
      _updateLeaveStatistics();
    } catch (e) {
      print('Error loading leaves: $e');
    }
  }

  /// Update leave statistics
  void _updateLeaveStatistics() {
    pendingLeavesCount.value = leaves
        .where((leave) => leave.status?.toLowerCase() == 'pending')
        .length;

    approvedLeavesCount.value = leaves
        .where((leave) => leave.status?.toLowerCase() == 'approved')
        .length;

    rejectedLeavesCount.value = leaves
        .where((leave) => leave.status?.toLowerCase() == 'rejected')
        .length;
  }

  /// Refresh leave data
  Future<void> refreshLeaves() async {
    await loadLeaves();
  }

  /// Get leave status color
  String getLeaveStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return 'success';
      case 'pending':
        return 'warning';
      case 'rejected':
        return 'error';
      default:
        return 'secondary';
    }
  }

  /// Get leave status icon
  String getLeaveStatusIcon(String? status) {
    switch (status?.toLowerCase()) {
      case 'approved':
        return 'check_circle_rounded';
      case 'pending':
        return 'schedule_rounded';
      case 'rejected':
        return 'cancel_rounded';
      default:
        return 'help_rounded';
    }
  }

  /// Get recent leaves (max 3)
  List<LeaveModel> getRecentLeaves() {
    return leaves.take(3).toList();
  }

  /// Get total leaves count
  int get totalLeavesCount => leaves.length;

  /// Get pending leaves count
  int get pendingCount => pendingLeavesCount.value;

  /// Get approved leaves count
  int get approvedCount => approvedLeavesCount.value;

  /// Get rejected leaves count
  int get rejectedCount => rejectedLeavesCount.value;
}
