import 'package:get/get.dart';
import 'package:sms/bindings/dashboard_binding/dashboard_binding.dart';
import 'package:sms/bindings/events_binding/events_binding.dart';
import 'package:sms/bindings/login_binding/login_binding.dart';
import 'package:sms/bindings/notice_binding/notice_binding.dart';
import 'package:sms/bindings/register_binding/register_binding.dart';
import 'package:sms/bindings/splash_binding/splash_binding.dart';
import 'package:sms/screens/dashboard/dashboard_view.dart';
import 'package:sms/screens/events/events_view.dart';
import 'package:sms/screens/login/login_view.dart';
import 'package:sms/screens/hr_screens/notice/views/notice_view.dart'
    as hr_notice;
import 'package:sms/screens/hr_screens/notice/add_notice/views/add_notice_view.dart';
import 'package:sms/bindings/notice_binding/add_notice_binding.dart';
import 'package:sms/screens/hr_screens/teacher_feedback/views/teacher_feedback_view.dart';
import 'package:sms/bindings/teacher_feedback_binding/teacher_feedback_binding.dart';
import 'package:sms/screens/hr_screens/vendors/views/vendor_view.dart';
import 'package:sms/screens/hr_screens/vendors/add_vendor/views/add_vendor_view.dart';
import 'package:sms/screens/hr_screens/vendors/add_vendor/views/vendor_document_upload_view.dart';
import 'package:sms/bindings/vendor_binding/vendor_binding.dart';
import 'package:sms/bindings/vendor_binding/vendor_document_binding.dart';
import 'package:sms/screens/register/register_view.dart';
import 'package:sms/screens/splash_screen/splash_view.dart';
import 'package:sms/screens/Student/student_time_table/views/timetable_view.dart';
import 'package:sms/bindings/time_table_binding/timetable_binding.dart';
import 'package:sms/screens/Student/student_profile/views/profile_view.dart';
import 'package:sms/bindings/profile_binding/profile_binding.dart';
import 'package:sms/screens/Student/transport/views/transport_view.dart';
import 'package:sms/bindings/transport_binding/transport_binding.dart';
import 'package:sms/screens/Student/student_attendance/views/attendance_view.dart';
import 'package:sms/bindings/attendance_binding/attendance_binding.dart';
import 'package:sms/screens/Student/student_exam_result/views/exam_result_view.dart';
import 'package:sms/bindings/exam_result_binding/exam_result_binding.dart';
import 'package:sms/screens/Student/student_home_work/views/homework_view.dart';
import 'package:sms/bindings/student_home_work_binding/homework_binding.dart';
import 'package:sms/screens/Student/exam_date_sheet/views/exam_date_sheet_view.dart';
import 'package:sms/bindings/exam_date_sheet_binding/exam_date_sheet_binding.dart';
import 'package:sms/screens/Accounts/student_registration/views/student_registration_view.dart';
import 'package:sms/bindings/student_registration_binding/student_registration_binding.dart';
import 'package:sms/screens/Accounts/teacher_salary/views/teacher_salary_view.dart';
import 'package:sms/bindings/teacher_salary_binding/teacher_salary_binding.dart';
import 'package:sms/screens/Accounts/student_record/views/student_record_view.dart';
import 'package:sms/bindings/student_record_binding/student_record_binding.dart';
import 'package:sms/screens/Accounts/expenses/views/expense_view.dart';
import 'package:sms/bindings/expenses_binding/expense_binding.dart';
import 'package:sms/screens/hr_screens/leave_manager/views/leave_manager_view.dart';
import 'package:sms/bindings/leave_manager_binding/leave_manager_binding.dart';
import 'package:sms/screens/hr_screens/staff/all_teachers/views/all_teachers_view.dart';
import 'package:sms/bindings/staff_binding/all_teachers_binding.dart';
import 'package:sms/screens/hr_screens/staff/teacher_registration/views/teacher_registration_view.dart';
import 'package:sms/bindings/staff_binding/teacher_registration_binding.dart';
import 'package:sms/screens/hr_screens/staff/teacher_details/views/teacher_details_view.dart';
import 'package:sms/bindings/staff_binding/teacher_details_binding.dart';
import 'package:sms/screens/hr_screens/staff/teacher_document_upload/views/teacher_document_upload_view.dart';
import 'package:sms/bindings/staff_binding/teacher_document_binding.dart';
import 'package:sms/core/middleware/role_middleware.dart';
import 'app_routes.dart';

class PageRoutes {
  static const INITIAL = AppRoutes.root;
  static const leftToRight = Transition.leftToRight;
  static final routes = [
    GetPage(
      name: AppRoutes.root,
      page: () => const SplashView(),
      transition: leftToRight,
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.login,
      page: () => const LoginView(),
      transition: leftToRight,
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.signUp,
      page: () => const RegisterView(),
      transition: leftToRight,
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.dashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
    ),
    // Role-based dashboard routes
    GetPage(
      name: AppRoutes.studentDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [TeacherRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.adminDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [AdminRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.accountDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.hrDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.classTeacherDashboard,
      page: () => const DashboardView(),
      transition: leftToRight,
      binding: DashboardBinding(),
      middlewares: [ClassTeacherRoleMiddleware()],
    ),
    // Student routes
    GetPage(
      name: AppRoutes.studentTimetable,
      page: () => const TimetableView(),
      transition: leftToRight,
      binding: TimetableBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentProfile,
      page: () => const ProfileView(),
      transition: leftToRight,
      binding: ProfileBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentTransport,
      page: () => const TransportView(),
      transition: leftToRight,
      binding: TransportBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentAttendance,
      page: () => const AttendanceView(),
      transition: leftToRight,
      binding: AttendanceBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentExamResult,
      page: () => const ExamResultView(),
      transition: leftToRight,
      binding: ExamResultBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentHomework,
      page: () => const HomeworkView(),
      transition: leftToRight,
      binding: HomeworkBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentExamDateSheet,
      page: () => const ExamDateSheetView(),
      transition: leftToRight,
      binding: ExamDateSheetBinding(),
      middlewares: [StudentRoleMiddleware()],
    ),
    // Account routes
    GetPage(
      name: AppRoutes.studentRegistration,
      page: () => const StudentRegistrationView(),
      transition: leftToRight,
      binding: StudentRegistrationBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherSalary,
      page: () => const TeacherSalaryView(),
      transition: leftToRight,
      binding: TeacherSalaryBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.studentRecord,
      page: () => const StudentRecordView(),
      transition: leftToRight,
      binding: StudentRecordBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.expenses,
      page: () => const ExpenseView(),
      transition: leftToRight,
      binding: ExpenseBinding(),
      middlewares: [AccountRoleMiddleware()],
    ),
    // HR routes
    GetPage(
      name: AppRoutes.leaveManager,
      page: () => const LeaveManagerView(),
      transition: leftToRight,
      binding: LeaveManagerBinding(),
      middlewares: [HRRoleMiddleware()],
    ),

    GetPage(
      name: AppRoutes.notice,
      page: () => const hr_notice.NoticeView(),
      transition: leftToRight,
      binding: NoticeBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.addNotice,
      page: () => const AddNoticeView(),
      transition: leftToRight,
      binding: AddNoticeBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.events,
      page: () => const EventsView(),
      transition: leftToRight,
      binding: EventsBinding(),
    ),

    // Staff Management routes
    GetPage(
      name: AppRoutes.allTeachers,
      page: () => const AllTeachersView(),
      transition: leftToRight,
      binding: AllTeachersBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherRegistration,
      page: () => const TeacherRegistrationView(),
      transition: leftToRight,
      binding: TeacherRegistrationBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherDetails,
      page: () => const TeacherDetailsView(),
      transition: leftToRight,
      binding: TeacherDetailsBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherDocumentUpload,
      page: () => const TeacherDocumentUploadView(),
      transition: leftToRight,
      binding: TeacherDocumentBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.teacherFeedback,
      page: () => const TeacherFeedbackView(),
      transition: leftToRight,
      binding: TeacherFeedbackBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    // Vendor Management routes
    GetPage(
      name: AppRoutes.vendors,
      page: () => const VendorView(),
      transition: leftToRight,
      binding: VendorBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.addVendor,
      page: () => const AddVendorView(),
      transition: leftToRight,
      binding: VendorBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
    GetPage(
      name: AppRoutes.vendorDocumentUpload,
      page: () => const VendorDocumentUploadView(),
      transition: leftToRight,
      binding: VendorDocumentBinding(),
      middlewares: [HRRoleMiddleware()],
    ),
  ];
}
