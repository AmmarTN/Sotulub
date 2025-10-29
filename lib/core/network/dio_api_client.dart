import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:sotulub_app/core/debug/logger.dart';
import 'package:sotulub_app/core/extensions/dartz.dart';
import 'package:sotulub_app/core/storage/sb_hive_storage_service.dart';
import 'package:sotulub_app/infrastructure/constants/api_endpoint_urls.dart';
import 'package:sotulub_app/infrastructure/constants/storage_contants.dart';
import 'package:sotulub_app/infrastructure/datasources/local_datasources/auth_local_data_source.dart';
import 'package:sotulub_app/presentation/common/cubit/language/language_cubit.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';
import 'api_constants.dart';
import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:injectable/injectable.dart';

const _connectionTimeoutDuration = Duration(seconds: 30);

/// will bypass accessToken check on these urls
const noneAuthedRestRoutes = [
  "blob",
  EndpointUrls.mobileAppSettings,


];

@injectable
class DioClient {
  final Dio dio;
  final AuthenticationLocalDataSource _authenticationLocalDataSource;
  final MainHiveStorageService storage;
  DioClient(
    this.dio,
    this._authenticationLocalDataSource,
    this.storage,
  ) {
    BaseOptions options = BaseOptions(
      baseUrl: ApiConstants.baseUrl,
    );
    options.connectTimeout = _connectionTimeoutDuration;
    options.receiveTimeout = _connectionTimeoutDuration;

    dio.options = options;
    if (kDebugMode) {
      dio.interceptors.add(TalkerDioLogger(
        settings: const TalkerDioLoggerSettings(
            printRequestData: true,
            printResponseHeaders: false,
            printRequestHeaders: false,
            printResponseMessage: false,
            printResponseData: false,
            enabled: false),
      ));
    }
    dio.interceptors.add(InterceptorsWrapper(
      onRequest:
          (RequestOptions options, RequestInterceptorHandler handler) async {
        final isFormData = options.data is FormData;

        // baseUrl printer
        if (!isFormData &&
            options.path.contains(EndpointUrls.mobileAppSettings)) {
          logger.i('Initial request : ${options.uri.toString()}');
        }
        options.headers['Accept'] = 'application/json';
        options.headers['Content-Type'] = 'application/json';
        options.headers['accept-language'] =
            storage.get(StorageConstants.localeLanguage) ??
                LocaleLanguage.en.name;
        //
        final isRefreshingAlready =
            !isFormData && options.path.contains(EndpointUrls.refreshTokens);

        final mustHaveAuthRest =
            !noneAuthedRestRoutes.any((x) => options.path.contains(x));

        if ((mustHaveAuthRest) && !isRefreshingAlready) {
          var cachedAuthEither =
              await _authenticationLocalDataSource.getCachedAuth();

          if (cachedAuthEither.isRight()) {
            var cachedToken = cachedAuthEither.asRight();
            // alternatively use checkTokenValidity
            if (JwtDecoder.isExpired(cachedToken.accessToken) ||
                JwtDecoder.getRemainingTime(cachedToken.accessToken) <
                    const Duration(hours: 1)) {
              // not to create cyclic injection of DioClient inside of AuthenticationRemoteDataSourceImpl
              /*final authenticationRemoteDataSource =
                  AuthenticationRemoteDataSourceImpl(
                      this, getIt<GoogleSignIn>());

              final refreshEither = await authenticationRemoteDataSource
                  .refreshAuthTokens(dto: cachedToken);
              if (refreshEither.isLeft()) {
                logger.w("[Warning] Refreshing token just failed");
                logger.i("[Info] Clearing User session cache");

                await _authenticationLocalDataSource.clearAuthCache();
              } else {
                final refreshedTokens = refreshEither.asRight();
                await _authenticationLocalDataSource.cacheAuth(refreshedTokens);
                options.headers['Authorization'] =
                    'Bearer ${refreshedTokens.accessToken}';
              }*/
            } else {
              options.headers['Authorization'] =
                  'Bearer ${cachedToken.accessToken}';
            }
            options.headers['Authorization'] =
                'Bearer ${cachedToken.accessToken}';
            if (!isFormData && options.path == EndpointUrls.getCurrentProfile) {
              logger.d(
                  'Authorization header : ${options.headers['Authorization'].toString()}');
              logger.d('Refresh token = ${cachedToken.refreshToken}');
            }
            //}
          }
        }

        return handler.next(options);
      },
      onResponse: (Response response,
          ResponseInterceptorHandler responseInterceptorHandler) {
        return responseInterceptorHandler.next(response);
      },
      onError: (DioException e,
          ErrorInterceptorHandler errorInterceptorHandler) async {
        return errorInterceptorHandler.next(e);
      },
    ));
  }
}
