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

  Future<Response> getAllShippingcompaines({
    required String countryCode,
  }) async {
    return await apiConsumer.get(
     
      "${EndPoints.shippingCompanies}/country/$countryCode",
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
