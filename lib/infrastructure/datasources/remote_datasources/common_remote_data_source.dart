import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:sotulub_app/core/erros/failures.dart';
import 'package:sotulub_app/core/network/dio_api_client.dart';
import 'package:sotulub_app/infrastructure/constants/api_endpoint_urls.dart';
import 'package:sotulub_app/infrastructure/errors/sp_exceptions.dart';
import 'package:sotulub_app/infrastructure/models/app_settings.dart';

abstract class CommonRemoteDataSource {
  /// Mobile App Settings
  Future<Either<Failure, AppSettings>> getAppSettingsData();
}

@Singleton(as: CommonRemoteDataSource)
class CommonRemoteDataSourceImpl implements CommonRemoteDataSource {
  final DioClient client;

  CommonRemoteDataSourceImpl(this.client);
  @override
  Future<Either<Failure, AppSettings>> getAppSettingsData() async {
    try {
      final Response response =
          await client.dio.get(EndpointUrls.mobileAppSettings);
      var data = Map<String, dynamic>.from(response.data);
      return Right(AppSettings.fromJson(data));
    } catch (e) {
      print(e);
      return Left(MainExceptions.exceptionToFailure(e));
    }
  }
}
