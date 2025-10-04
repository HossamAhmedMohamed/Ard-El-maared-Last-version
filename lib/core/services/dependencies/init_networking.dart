 

import 'package:ardualmuearid/core/api/api_consumer.dart';
import 'package:ardualmuearid/core/api/dio_consumer.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';

Future<void> initNetworking() async {
  sl.registerSingleton<ApiConsumer>(DioConsumer(dio: sl()));
 
}
