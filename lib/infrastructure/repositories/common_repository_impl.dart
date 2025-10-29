import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:sotulub_app/core/erros/failures.dart';
import 'package:sotulub_app/infrastructure/datasources/remote_datasources/common_remote_data_source.dart';
import 'package:sotulub_app/infrastructure/models/app_settings.dart';

abstract class ICommonRepository {
  /// Mobile App Settings
  Future<Either<Failure, AppSettings>> getAppSettingsData();
}

@Singleton(as: ICommonRepository)
class CommonRepositoryImpl implements ICommonRepository {
  final CommonRemoteDataSource remoteDataSource;

  const CommonRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, AppSettings>> getAppSettingsData() {
    return remoteDataSource.getAppSettingsData();
  }
}
