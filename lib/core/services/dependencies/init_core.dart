
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:dio/dio.dart';

Future<void> initCore() async {
  sl.registerSingleton<Dio>(Dio());
  sl.registerSingleton<CacheHelper>(CacheHelper());
  sl.registerSingleton<SecureCacheHelper>(SecureCacheHelper());
}
