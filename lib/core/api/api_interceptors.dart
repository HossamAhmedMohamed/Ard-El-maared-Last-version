import 'package:ardualmuearid/routing/app_router.dart';
import 'package:ardualmuearid/routing/router_generator.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';

class ApiInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // ... نفس منطق إضافة التوكن
    super.onRequest(options, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response?.statusCode == 401 && err.response?.data['message'] != "Invalid credentials") {
      Fluttertoast.showToast(
        msg: "يجب عليك تسجيل الدخول أولاً للمتابعة",
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.TOP,
        backgroundColor: Colors.red,
        textColor: Colors.white,
        fontSize: 16.0,
      );

      final context = navigatorKey.currentContext;

      if (context != null) {
        context.go(AppRouter.login);
      }

      return super.onError(err, handler);
    }

    super.onError(err, handler);
  }
}
