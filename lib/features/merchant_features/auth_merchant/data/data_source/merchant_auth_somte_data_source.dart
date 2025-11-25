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
            "Bearer eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJzdWIiOiJhZG1pbi1maXhlZC1pZCIsImVtYWlsIjoiYWRtaW5AZmFpcmdyb3VuZC5jb20iLCJyb2xlIjoiYWRtaW4iLCJpYXQiOjE3NjQwMTcwMTUsImV4cCI6MTc2NDEwMzQxNX0.lnUQYftSOo-o8i9kR718-pQuDqfE28fq4TlheUC7igU",
      },
      EndPoints.shippingCompanies,
    );
  }

  Future<Response> createStore({required Map<String, dynamic> data}) async {
    return await apiConsumer.post(EndPoints.createStore, data: data);
  }
}
