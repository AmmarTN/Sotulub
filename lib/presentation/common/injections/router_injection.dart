import 'package:injectable/injectable.dart';
import 'package:sotulub_app/presentation/common/routes/router.dart';

@module
abstract class RoutesInjectableModule {
  @lazySingleton
  AppRouter get appRouter => AppRouter();
}
