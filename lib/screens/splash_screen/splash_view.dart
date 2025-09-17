import 'package:flutter/material.dart';
import 'package:sms/core/base/baseController.dart';
import 'package:sms/screens/splash_screen/splash_controller.dart';

class SplashView extends BasePage<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator());
  }
}
