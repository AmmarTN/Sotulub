import 'dart:io';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

import 'package:dio/dio.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:injectable/injectable.dart';
import 'package:sotulub_app/core/storage/sb_hive_storage_service.dart';
import 'package:sotulub_app/presentation/features/bottom_nav_layout_manager.dart/widgets/BottomNavLayoutResources/page_stack.dart';

@module
abstract class ExternalLibraryInjectableModule {
  @lazySingleton
  Dio get dio => Dio();

  @lazySingleton
  FlutterSecureStorage get prefs => const FlutterSecureStorage();

  @lazySingleton
  ReorderToFrontPageStack get bottomNavPageStack =>
      ReorderToFrontPageStack(initialPage: 0);

  @preResolve
  @lazySingleton
  Future<MainHiveStorageService> get openBox async {
    await Hive.initFlutter();
    final MainHiveStorageService initializedStorageService =
        MainHiveStorageService();
    await initializedStorageService.init();
    return initializedStorageService;
  }

  

  /*@lazySingleton
  FlutterLocalNotificationsPlugin get flutterLocalNotificationsPlugin =>
      FlutterLocalNotificationsPlugin();

  @lazySingleton
  CiscoSdkService get ciscoSdkService {
    return CiscoSdkService(
      appId:
          Platform.isIOS ? ApiConstants.iOSBundleId : ApiConstants.androidAppId,
      apiKey: Platform.isIOS
          ? ApiConstants.iOSAppDnaSpacesKey
          : ApiConstants.androidAppDnaSpacesKey,
      region: NativeConstants.hiaCiscoSdkRegion,
    );
  }*/

  /*@injectable
  IO.Socket get webSocket {
    return IO.io(
      ApiConstants.baseUrl,
      IO.OptionBuilder()
          .setTransports(['websocket'])
          .setPath('/mobile-ws')
          .disableAutoConnect()
          .enableReconnection()
          .setRetries(10)
          .setReconnectionDelay(5000)
          .build(),
    );
  }*/
}
