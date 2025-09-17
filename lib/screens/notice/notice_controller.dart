import 'package:get/get.dart';
import 'package:sms/core/base/baseController.dart';
import 'package:sms/data_modal/dashboard_models.dart';

class NoticeController extends BaseController {
  final RxList<NoticeModel> notices = <NoticeModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    notices.value = Get.arguments['notices'];
  }
}
