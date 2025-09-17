import 'package:get/get.dart';
import 'package:sms/core/base/baseController.dart';
import 'package:sms/data_modal/dashboard_models.dart';

class EventsController extends BaseController {
  final RxList<EventModel> events = <EventModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    events.value = Get.arguments['events'];
  }
}
