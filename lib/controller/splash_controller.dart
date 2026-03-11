import 'package:flutter_extension/controller/auth_controller.dart';
import 'package:flutter_extension/helper/route_helper.dart';
import 'package:get/get.dart';

class SplashController extends GetxController {
  void jumpNextScreen() {
    final authController = Get.find<AuthController>();

    if (authController.isLoggedIn) {
      authController.loadSavedUser();
      Get.offNamed(AppRoutes.mainScreen);
    } else {
      Get.offNamed(AppRoutes.loginScreen);
    }
  }
}
