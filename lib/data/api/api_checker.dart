import 'package:dio/dio.dart';
import 'package:flutter_extension/views/base/custom_snackbar.dart';

class ApiChecker {
  static void checkApi(DioException error, {bool getXSnackBar = false}) {
    String message;

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      message = 'Server is taking too long to respond. Please try again.';
    } else if (error.type == DioExceptionType.connectionError) {
      message = 'No internet connection. Please check your network.';
    } else if (error.response != null) {
      final data = error.response?.data;
      if (data is Map && data.containsKey('message')) {
        message = data['message'];
      } else {
        message = 'Something went wrong. Please try again.';
      }
    } else {
      message = 'Something went wrong. Please try again.';
    }

    showCustomSnackBar(message, getXSnackBar: getXSnackBar);
  }
}
