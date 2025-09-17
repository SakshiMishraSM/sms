class AppRoutes {
  static const String root = '/root';
  static const String login = '/login';
  static const String signUp = '/signUp';
  static const String dashboard = '/dashboard';

  // Role-based dashboard routes
  static const String studentDashboard = '/student-dashboard';
  static const String teacherDashboard = '/teacher-dashboard';
  static const String adminDashboard = '/admin-dashboard';
  static const String accountDashboard = '/account-dashboard';
  static const String hrDashboard = '/hr-dashboard';
  static const String classTeacherDashboard = '/class-teacher-dashboard';

  // Student routes
  static const String studentTimetable = '/student-timetable';
  static const String studentProfile = '/student-profile';
  static const String studentTransport = '/student-transport';
  static const String studentAttendance = '/student-attendance';
  static const String studentExamResult = '/student-exam-result';
  static const String studentHomework = '/student-homework';
  static const String studentExamDateSheet = '/student-exam-datesheet';

  // Account routes
  static const String studentRegistration = '/student-registration';
  static const String teacherSalary = '/teacher-salary';
  static const String studentRecord = '/student-record';
  static const String expenses = '/expenses';

  // HR routes
  static const String leaveManager = '/leave-manager';
  static const String allTeachers = '/all-teachers';
  static const String teacherRegistration = '/teacher-registration';
  static const String teacherDetails = '/teacher-details';
  static const String teacherDocumentUpload = '/teacher-document-upload';
  static const String teacherFeedback = '/teacher-feedback';

  // Notice routes
  static const String notice = '/notice';
  static const String addNotice = '/add-notice';
  static const String events = '/events';

  // Vendor Management
  static const String vendors = '/vendors';
  static const String addVendor = '/add-vendor';
  static const String vendorDocumentUpload = '/vendor-document-upload';
}
