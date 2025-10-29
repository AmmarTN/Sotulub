import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:sotulub_app/main.dart';


class AppEnvState {
  AppEnvState._();
  // Defaults to prod but gets set from main.dart
  //static Environment appEnvironment = Environment.production;

  static bool get isProd => false;
  static bool get isStaging => false;
  static bool get isDevelopment => true;
  // Device preview enabled only in non-release builds.
  static bool get devicePreviewEnabled => !kReleaseMode && buildDevicePreview;
  //Dev
  static const int devIosBackendVersion = 1;
  static const int devAndroidBackendVersion = 1;
  //Stg
  static const int stgIosBackendVersion = 1;
  static const int stgAndroidBackendVersion = 1;
  //Prod
  static const int prodIosBackendVersion = 1;
  static const int prodAndroidBackendVersion = 1;
  // dynamic
  static int iosBackendVersion = isProd
      ? prodIosBackendVersion
      : isStaging
          ? stgIosBackendVersion
          : devIosBackendVersion;
  static int androidBackendVersion = isProd
      ? prodAndroidBackendVersion
      : isStaging
          ? stgAndroidBackendVersion
          : devAndroidBackendVersion;

  static bool get isAndroid => Platform.isAndroid;

  static String get androidProdVersion => 'Ver 1.0';
  static String get iosProdVersion => 'Ver 1.0';
  static String get prodVersion =>
      isAndroid ? androidProdVersion : iosProdVersion;
  static String get androidDevVersion => 'Ver 1.0';
  static String get iosTFVersion => 'TF 1.0';
  static String get devVersion => isAndroid ? androidDevVersion : iosTFVersion;
  static int get currentBackendVersion =>
      isAndroid ? androidBackendVersion : iosBackendVersion;
  static String get appVersion => isProd ? prodVersion : devVersion;

  // App version
  static String appUnifiedVersion =
      "${isProd ? "" : "Dev"} $appVersion.$currentBackendVersion";
}
