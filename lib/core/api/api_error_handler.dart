import 'package:ardualmuearid/core/api/api_error_factory.dart';
import 'package:ardualmuearid/core/api/api_error_model.dart';
import 'package:ardualmuearid/core/api/dio_exception_type_extension.dart';
import 'package:ardualmuearid/core/api/local_status_codes.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

class ApiErrorHandler {
  static ApiErrorModel handle(dynamic e) {
    if (e is Exception) {
      if (e is DioException) {
        return e.when(
          connectionError: () => ApiErrorModel(
            message:
                "No internet connection. Please check your Wi-Fi or mobile data.",
            icon: Icons.wifi_off,
            statusCode: LocalStatusCodes.connectionError,
          ),
          connectionTimeout: () => ApiErrorModel(
            message:
                "The connection took too long. Try checking your internet or try again later.",
            icon: Icons.timer_off,
            statusCode: LocalStatusCodes.connectionTimeout,
          ),
          sendTimeout: () => ApiErrorModel(
            message: "Request timed out while sending data. Please try again.",
            icon: Icons.send,
            statusCode: LocalStatusCodes.sendTimeout,
          ),
          receiveTimeout: () => ApiErrorModel(
            message: "Server took too long to respond. Please try again later.",
            icon: Icons.downloading,
            statusCode: LocalStatusCodes.receiveTimeout,
          ),
          badCertificate: () => ApiErrorModel(
            message:
                "Security issue detected with the server. Connection not secure.",
            icon: Icons.security,
            statusCode: LocalStatusCodes.badCertificate,
          ),
          badResponse: () {
            final data = e.response?.data;

            //Html Response
            if (data is String ) {
              return ApiErrorModel(
                message: data,  
                icon: Icons.warning,
                statusCode:
                    e.response?.statusCode ?? LocalStatusCodes.badResponse,
              );
            }

            

            if (e.response == null) {
              return ApiErrorModel(
                message: "No response from server",
                icon: Icons.error,
                statusCode: LocalStatusCodes.badResponse,
              );
            }

         
            if (data is Map<String, dynamic>) {
              return ApiErrorModel(
                message: ApiErrorModel.fromJson(data).message,
                icon: Icons.warning,
                statusCode:
                    e.response?.statusCode ?? LocalStatusCodes.badResponse,
              );
            }

           
            return ApiErrorModel(
              message: "Unexpected server response",
              icon: Icons.error,
              statusCode:
                  e.response?.statusCode ?? LocalStatusCodes.badResponse,
            );
          },
          cancel: () => ApiErrorModel(
            message: "The request was cancelled. Please try again.",
            icon: Icons.cancel,
            statusCode: LocalStatusCodes.cancel,
          ),
          unknown: () => ApiErrorModel(
            message:
                "Something went wrong. Please check your connection and try again.",
            icon: Icons.error_outline,
            statusCode: LocalStatusCodes.unknown,
          ),
        );
      } else {
        return ApiErrorFactory.defaultError;
      }
    }
    return ApiErrorFactory.defaultError;
  }
}
