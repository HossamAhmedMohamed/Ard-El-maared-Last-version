import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/end_points.dart';
import 'package:dio/dio.dart';

class MerchantAuthSomteDataSource {
  final ApiConsumer apiConsumer;

  MerchantAuthSomteDataSource({required this.apiConsumer});

  Future<Response> registerMerchant({
    required Map<String, dynamic> data,
  }) async {
    return await apiConsumer.post(EndPoints.registerMerchant, data: data);
  }

  Future<Response> getAllShippingcompaines() async {
    return await apiConsumer.get(
      headers: {
        "Authorization":
            "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhZG1pbi1maXhlZC1pZCIsImVtYWlsIjoiYWRtaW5AZmFpcmdyb3VuZC5jb20iLCJyb2xlIjoiYWRtaW4iLCJpYXQiOjE3NjQzOTc2OTMsImV4cCI6MTc2NDQ4NDA5M30.yJiWjStuexJbgCNbC1mSZsDGyu2wUKw50lXxq1Ft4_g",
      },
      EndPoints.shippingCompanies,
    );
  }

  Future<Response> setupMerchantBasicInfo({
    required Map<String, dynamic> data,
    required String merchantId,
  }) async {
    return await apiConsumer.post(
      "${EndPoints.merchantOnboarding}/$merchantId/store",
      data: data,
    );
  }

  Future<Response> setupMerchantSocialMedia({
    required Map<String, dynamic> data,
    required String merchantId,
  }) async {
    return await apiConsumer.post(
      "${EndPoints.merchantOnboarding}/$merchantId/store/social",
      data: data,
    );
  }

  Future<Response> setupMerchantBankingInfo({
    required Map<String, dynamic> data,
    required String merchantId,
  }) async {
    return await apiConsumer.post(
      "${EndPoints.merchantOnboarding}/$merchantId/banking",
      data: data,
    );
  }

  Future<Response> setupMerchantImages({
    required FormData data,
    required String merchantId,
  }) async {
    return await apiConsumer.post(
      "${EndPoints.merchantOnboarding}/$merchantId/store/media",
      data: data,
    );
  }
}
