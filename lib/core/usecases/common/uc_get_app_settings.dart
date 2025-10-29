import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:sotulub_app/core/erros/failures.dart';
import 'package:sotulub_app/core/usecases/usecase.dart';
import 'package:sotulub_app/infrastructure/models/app_settings.dart';
import 'package:sotulub_app/infrastructure/repositories/common_repository_impl.dart';

@singleton
class GetAppSettings implements Usecase<AppSettings, NoParams> {
  final ICommonRepository repository;

  GetAppSettings(this.repository);

  @override
  Future<Either<Failure, AppSettings>> call(NoParams _) async {
    return await repository.getAppSettingsData();
  }
}
