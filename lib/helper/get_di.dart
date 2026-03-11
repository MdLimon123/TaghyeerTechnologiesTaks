import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_extension/controller/auth_controller.dart';
import 'package:flutter_extension/controller/post_controller.dart';
import 'package:flutter_extension/controller/product_controller.dart';
import 'package:flutter_extension/controller/splash_controller.dart';
import 'package:flutter_extension/data/api/api_client.dart';
import 'package:flutter_extension/data/repo/auth_repo.dart';
import 'package:flutter_extension/data/repo/post_repo.dart';
import 'package:flutter_extension/data/repo/product_repo.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../controller/localization_controller.dart';
import '../controller/theme_controller.dart';
import '../data/model/language_model.dart';
import '../util/app_constants.dart';

Future<Map<String, Map<String, String>>> init() async {
  // Core - permanent instances
  final sharedPreferences = await SharedPreferences.getInstance();
  Get.put(sharedPreferences, permanent: true);
  Get.put(ApiClient(), permanent: true);

  // Repositories - permanent instances
  Get.put(AuthRepo(apiClient: Get.find(), sharedPreferences: Get.find()), permanent: true);
  Get.put(ProductRepo(apiClient: Get.find()), permanent: true);
  Get.put(PostRepo(apiClient: Get.find()), permanent: true);

  // Controllers - fenix: true so they recreate after disposal
  Get.put(ThemeController(sharedPreferences: Get.find()), permanent: true);
  Get.put(LocalizationController(sharedPreferences: Get.find()), permanent: true);
  Get.put(AuthController(authRepo: Get.find()), permanent: true);
  Get.lazyPut(() => SplashController(), fenix: true);
  Get.lazyPut(() => ProductController(productRepo: Get.find()), fenix: true);
  Get.lazyPut(() => PostController(postRepo: Get.find()), fenix: true);

  // Retrieving localized data
  Map<String, Map<String, String>> languages = {};
  for (LanguageModel languageModel in AppConstants.languages) {
    String jsonStringValues = await rootBundle
        .loadString('assets/language/${languageModel.languageCode}.json');
    Map<String, dynamic> mappedJson = json.decode(jsonStringValues);
    Map<String, String> jsonMap = {};
    mappedJson.forEach((key, value) {
      jsonMap[key] = value.toString();
    });
    languages['${languageModel.languageCode}_${languageModel.countryCode}'] =
        jsonMap;
  }
  return languages;
}
