import 'package:ardualmuearid/ardualmuearid_app.dart';
import 'package:ardualmuearid/core/cache/cache_helper.dart';
import 'package:ardualmuearid/core/cache/secure_cache_storage.dart';
import 'package:ardualmuearid/core/notifications/push_notification.dart';
import 'package:ardualmuearid/core/services/service_locator.dart';
import 'package:ardualmuearid/firebase_options.dart';
import 'package:device_preview/device_preview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await ScreenUtil.ensureScreenSize();
  await setupServiceLocator();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await sl<CacheHelper>().init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await PushNotificationsService.init();
  await PushNotificationsService.handleNotifications();
  await checkIfUserIsLoggedIn();
  runApp(
    DevicePreview(
      enabled: kDebugMode,
      builder: (context) => const ArdualmuearidApp(),
    ),
  );
}

bool isLoggedInUser = false;

checkIfUserIsLoggedIn() async {
  final token = await sl<SecureCacheHelper>().getData(key: 'accessToken');
  if (token != null && token.isNotEmpty) {
    isLoggedInUser = true;
  } else {
    isLoggedInUser = false;
  }
}
