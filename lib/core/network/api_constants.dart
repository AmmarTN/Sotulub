import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sotulub_app/core/app.dart';
import 'package:sotulub_app/infrastructure/constants/api_endpoint_urls.dart';

class ApiConstants {
  static bool isProd = AppEnvState.isProd;
  static bool isStaging = AppEnvState.isStaging;
  static bool isDevelopment = AppEnvState.isDevelopment;

  static String baseUrl = dotenv.env['BASE_URL']!;
  static String googleClientIdIos = dotenv.env['GOOGLE_CLIENT_ID_IOS']!;
  static String googleServerId = dotenv.env['GOOGLE_SERVER_ID']!;
  static String visioMapUrl = baseUrl + EndpointUrls.visioWebviewUrl;
  static String androidAppId = dotenv.env['ANDROID_APPLICATION_ID']!;
  static String iOSBundleId = dotenv.env['IOS_BUNDLE_ID']!;
  static String androidAppDnaSpacesKey =
      dotenv.env['ANDROID_APP_CISCO_DNA_SPACES_KEY']!;
  static String iOSAppDnaSpacesKey =
      dotenv.env['IOS_APP_CISCO_DNA_SPACES_KEY']!;
}
