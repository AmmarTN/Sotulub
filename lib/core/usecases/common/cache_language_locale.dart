import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';
import 'package:sotulub_app/core/erros/failures.dart';
import 'package:sotulub_app/core/extensions/dartz.dart';
import 'package:sotulub_app/core/usecases/usecase.dart';
import 'package:sotulub_app/infrastructure/datasources/local_datasources/common_local_data_source.dart';
import 'package:sotulub_app/presentation/common/cubit/language/language_cubit.dart';

@singleton
class CacheLanguageLocale implements Usecase<Unit, LocaleLanguage> {
  final CommonLocalDataSource localDataSource;

  CacheLanguageLocale(this.localDataSource);

  @override
  Future<Either<Failure, Unit>> call(LocaleLanguage param) async {
    final languageEither = localDataSource.cacheLanguage(param);
    if (languageEither.isLeft()) return Left(languageEither.asLeft());
    return const Right(unit);
  }
}
