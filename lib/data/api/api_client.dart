import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_extension/data/api/api_constant.dart';
import 'package:get/get.dart' hide Response, FormData, MultipartFile;
import 'package:shared_preferences/shared_preferences.dart';

import '../../util/app_constants.dart';

class ApiClient extends GetxService {
  static ApiClient get instance => Get.find<ApiClient>();

  late Dio _dio;
  static SharedPreferences? _prefs;
  static String? token;

  static final String noInternetMessage = 'Connection to server failed';
  static const int timeoutInSeconds = 30;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstant.BASE_URL,
        connectTimeout: const Duration(seconds: timeoutInSeconds),
        receiveTimeout: const Duration(seconds: timeoutInSeconds),
        sendTimeout: const Duration(seconds: timeoutInSeconds),
        headers: {
          'Content-Type': 'application/json',
        },
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          if (_prefs == null) await _loadPrefs();
          if (token != null && token!.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $token';
          }
          debugPrint('====> API Call: ${options.method} ${options.uri}');
          debugPrint('====> Headers: ${options.headers}');
          if (options.data != null) {
            debugPrint('====> Body: ${options.data}');
          }
          handler.next(options);
        },
        onResponse: (response, handler) {
          debugPrint(
            '====> API Response: [${response.statusCode}] ${response.requestOptions.uri}',
          );
          handler.next(response);
        },
        onError: (error, handler) {
          debugPrint(
            '====> API Error: [${error.response?.statusCode}] ${error.requestOptions.uri}',
          );
          debugPrint('====> Error: ${error.message}');
          handler.next(error);
        },
      ),
    );
  }

  static Future<void> _loadPrefs() async {
    _prefs ??= await SharedPreferences.getInstance();
    token = _prefs?.getString(AppConstants.TOKEN) ?? "";
  }

  static Future<void> updateToken(String newToken) async {
    _prefs ??= await SharedPreferences.getInstance();
    token = newToken;
    await _prefs?.setString(AppConstants.TOKEN, newToken);
  }

  Future<Response> getData(
    String uri, {
    Map<String, dynamic>? query,
  }) async {
    try {
      return await _dio.get(uri, queryParameters: query);
    } on DioException {
      rethrow;
    }
  }

  Future<Response> postData(
    String uri,
    dynamic body,
  ) async {
    try {
      return await _dio.post(uri, data: body);
    } on DioException {
      rethrow;
    }
  }

  Future<Response> putData(
    String uri,
    dynamic body,
  ) async {
    try {
      return await _dio.put(uri, data: body);
    } on DioException {
      rethrow;
    }
  }

  Future<Response> deleteData(
    String uri, {
    dynamic body,
  }) async {
    try {
      return await _dio.delete(uri, data: body);
    } on DioException {
      rethrow;
    }
  }
}
