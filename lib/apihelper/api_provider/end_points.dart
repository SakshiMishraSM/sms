class EndPoints {
  /// auth
  static const String login = 'user/login';
  static const String signUp = 'user/register';

  /// dashboard
  static const String getAllNotices = 'notice/getAllNotice';
  static const String getAllEvents = 'upcomingEvent/getAllEvents';
  static const String getComplaintsByStudentId =
      'complain/getComplainByStudentId';

  /// notice management
  static const String addNotice = 'notice/addNotice';
  static const String updateNotice = 'notice/updateNotice';
  static const String deleteNotice = 'notice/deleteNotice';

  /// teacher feedback
  static const String createTeacherFeedback = 'teacherFeedback/createFeedback';

  /// student
  static const String getStudentById = 'student/getStudentById';
  static const String getTimetableByClassSection =
      'classtimetable/getByClassSection';
  static const String getStudentProfile = 'student/getStudentById';
  static const String getStudentAttendance = 'attendance/student';
  static const String getStudentExamResult = 'examResult/student';
  static const String getHomeworkByClassSection =
      'homework/getHomeworkByClassIdAndSectionId';
  static const String getExamDateSheet = 'api/exams/getByClassSection';

  /// student registration
  static const String getAllClasses = 'classmaster/getAllClass';
  static const String getSectionsByClassId =
      'sectionmaster/getSectionByClassId';
  static const String getAllStreams = 'streammaster/getAllStream';
  static const String getAllTransport = 'transportMaster/getAllTransport';
  static const String saveStudent = 'student/saveStudent';
  static const String uploadStudentDocument = 'student/uploadStudentDocument';

  /// teacher salary
  static const String getAllTeachersSalary = 'teacher/getAllTeacherSalary';

  /// student record
  static const String getStudentsByClassAndSection =
      'student/getStudentByClassAndSectionId';

  /// expenses
  static const String getAllExpenses = 'addExpense/getAllExpense';
  static const String addExpense = 'addExpense/addExpense';
  static const String updateExpense = 'addExpense/updateExpense';
  static const String deleteExpense = 'addExpense/deleteExpense';

  /// leave management
  static const String getAllTeacherLeaves = 'leave/getAllTeacherLeave';
  static const String updateLeaveStatus = 'leave/updateLeaveStatus';

  /// staff management
  static const String getAllTeachers = 'teacher/getAllTeacher';
  static const String saveTeacher = 'teacher/save';
  static const String updateTeacher = 'teacher/updateTeacher';
  static const String uploadTeacherDocument = 'teacher/uploadTeacherDocument';

  /// vendor management
  static const String getAllVendors = 'vendor/getAllVendor';
  static const String saveVendor = 'vendor/saveVendor';
  static const String updateVendor = 'vendor/updateVendor';
  static const String deleteVendor = 'vendor/deleteVendor';
  static const String uploadVendorDocument = 'vendor/uploadVendorDocument';
}
