// ignore_for_file: depend_on_referenced_packages


import 'package:device_info_plus/device_info_plus.dart';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart';
import 'package:login_api/src/core/services/local_db_service/secure_storage.dart';
import 'package:login_api/src/core/services/network_service/api_service.dart' show ApiService;
import 'package:login_api/src/core/utils/app_logger.dart';
import 'package:login_api/src/modules/upload_image/data/sources/upload_image_remote.dart'; 
final locator = GetIt.instance;

setupLocator() {
  appPrint("***Setup Registry***");
  locator.registerLazySingleton<Prefs>(() => Prefs());
  locator.registerLazySingleton<Client>(() => Client());
  // locator.registerLazySingleton<LocationService>(() => LocationService());
  locator.registerLazySingleton<DeviceInfoPlugin>(() => DeviceInfoPlugin());
// locator.registerLazySingleton<AuthHandler>(() => AuthHandler());

  locator.registerLazySingleton<ApiService>(() => ApiService());
  // locator.registerLazySingleton<ApplyLeaveImple>(
  //     () => ApplyLeaveImple(locator<ApiService>()));
  // locator.registerLazySingleton<LeaveSummaryImple>(
  //     () => LeaveSummaryImple(locator<ApiService>()));
  // locator.registerLazySingleton<AttendantRemoteImpl>(
  //     () => AttendantRemoteImpl(locator<ApiService>()));
  locator.registerFactory<UploadImgRepositoryIml>(
    () => UploadImgRepositoryIml(locator<ApiService>()),
  );

  // locator.registerFactory<ExpenseImple>(
  //   () => ExpenseImple(locator<ApiService>()),
  // );
  // locator.registerFactory<TaskImple>(
  //   () => TaskImple(locator<ApiService>()),
  // );

  locator.registerLazySingleton(
    () => const FlutterSecureStorage(
      aOptions: AndroidOptions(
        encryptedSharedPreferences: true,
      ),
      iOptions: IOSOptions.defaultOptions,
    ),
  );
}
