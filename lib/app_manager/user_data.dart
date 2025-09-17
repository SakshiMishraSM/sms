import 'package:get_storage/get_storage.dart';
import 'package:sms/data_modal/student_models.dart';

import '../core/base/baseController.dart';
import '../core/routes/app_routes.dart';
import '../data_modal/login_modal.dart';

class UserData extends BaseController {
  final loginData = GetStorage('loginData');
  final studentData = GetStorage('studentData');

  var setOnboardingVal = GetStorage('onboardingVal');
  final loginTime = GetStorage('loginTime');
  final baseUrl = GetStorage('baseUrl');

  LoginModal get getLoginData =>
      LoginModal.fromJson(loginData.read('loginData') ?? {});

  StudentModel get getStudentData =>
      StudentModel.fromJson(studentData.read('studentData') ?? {});

  String? get getLoginTime => loginTime.read('loginTime');
  String? get getBaseUrl => baseUrl.read('baseUrl');

  void addLoginData(dynamic val) async {
    await loginData.write('loginData', val);
    update();
  }

  void addStudentData(StudentModel val) async {
    print('addStudentData: $val');
    await studentData.write('studentData', val);
    update();
  }

  void setLoginTime(dynamic val) async {
    await loginTime.write('loginTime', val);
    update();
  }

  void setBaseUrl(dynamic val) async {
    await baseUrl.write('baseUrl', val);
    update();
  }

  setOnboardingScreen(dynamic val) async {
    await setOnboardingVal.write('onboardingVal', val);
    update();
  }

  int? get getOnboardingVal => setOnboardingVal.read('onboardingVal') ?? 0;

  void removeUserData() async {
    await loginData.remove('loginData');
    await studentData.remove('studentData');
    await loginTime.remove('loginTime');
    await baseUrl.remove('baseUrl');
    pushAndRemoveUntil(AppRoutes.login);
    update();
  }
}
