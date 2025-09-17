import 'package:sms/app_manager/user_data.dart';
import 'package:sms/core/base/baseController.dart';
import 'package:sms/core/routes/app_routes.dart';
import 'package:sms/core/navigation/role_navigation.dart';

class SplashController extends BaseController {
  _checkLogin() {
    print('checkLogin');

    Future.delayed(const Duration(seconds: 2), () {
      final accessToken = UserData().getLoginData.accessToken;
      final bool isTokenValid = accessToken != null && accessToken.isNotEmpty;
      if (isTokenValid) {
        // Navigate to role-based dashboard
        RoleNavigation.navigateToRoleBasedDashboard();
      } else {
        pushAndRemoveUntil(AppRoutes.login);
      }
    });
  }

  @override
  void onInit() {
    super.onInit();
    _checkLogin();
    print('onInit');
  }
}
