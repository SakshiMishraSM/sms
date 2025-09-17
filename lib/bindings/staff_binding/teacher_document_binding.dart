import 'package:get/get.dart';
import 'package:sms/screens/hr_screens/staff/controllers/teacher_document_controller.dart';

class TeacherDocumentBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TeacherDocumentController>(() => TeacherDocumentController());
  }
}
