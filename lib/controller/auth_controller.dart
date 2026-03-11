import 'package:dio/dio.dart';
import 'package:flutter_extension/data/api/api_checker.dart';
import 'package:flutter_extension/data/model/user_model.dart';
import 'package:flutter_extension/data/repo/auth_repo.dart';
import 'package:flutter_extension/helper/route_helper.dart';
import 'package:flutter_extension/views/base/custom_snackbar.dart';
import 'package:get/get.dart';

class AuthController extends GetxController {
  final AuthRepo authRepo;

  AuthController({required this.authRepo});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UserModel? _user;
  UserModel? get user => _user;

  bool get isLoggedIn => authRepo.isLoggedIn();

  void loadSavedUser() {
    _user = authRepo.getSavedUser();
    update();
  }

  Future<void> login(String username, String password) async {
    if (username.isEmpty || password.isEmpty) {
      showCustomSnackBar('Please enter username and password');
      return;
    }

    _isLoading = true;
    update();

    try {
      final user = await authRepo.login(username, password);
      _user = user;
      await authRepo.saveUser(user);
      Get.offAllNamed(AppRoutes.mainScreen);
    } on DioException catch (e) {
      ApiChecker.checkApi(e, getXSnackBar: true);
    } finally {
      _isLoading = false;
      update();
    }
  }

  Future<void> logout() async {
    await authRepo.logout();
    _user = null;
    update();
    Get.offAllNamed(AppRoutes.loginScreen);
  }
}
