import 'dart:convert';

import 'package:flutter_extension/data/api/api_client.dart';
import 'package:flutter_extension/data/api/api_constant.dart';
import 'package:flutter_extension/data/model/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../util/app_constants.dart';

class AuthRepo {
  final ApiClient apiClient;
  final SharedPreferences sharedPreferences;

  AuthRepo({required this.apiClient, required this.sharedPreferences});

  Future<UserModel> login(String username, String password) async {
    final response = await apiClient.postData(
      ApiConstant.LOGIN,
      {
        'username': username,
        'password': password,
        'expiresInMins': 30,
      },
    );
    return UserModel.fromJson(response.data);
  }

  Future<void> saveUser(UserModel user) async {
    await sharedPreferences.setString(
      AppConstants.USER_DATA,
      jsonEncode(user.toJson()),
    );
    await sharedPreferences.setString(AppConstants.TOKEN, user.accessToken);
    await ApiClient.updateToken(user.accessToken);
  }

  UserModel? getSavedUser() {
    final data = sharedPreferences.getString(AppConstants.USER_DATA);
    if (data != null && data.isNotEmpty) {
      return UserModel.fromJson(jsonDecode(data));
    }
    return null;
  }

  bool isLoggedIn() {
    final token = sharedPreferences.getString(AppConstants.TOKEN);
    return token != null && token.isNotEmpty;
  }

  Future<void> logout() async {
    await sharedPreferences.remove(AppConstants.TOKEN);
    await sharedPreferences.remove(AppConstants.USER_DATA);
    await ApiClient.updateToken('');
  }
}
