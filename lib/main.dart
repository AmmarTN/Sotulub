import 'dart:async';

import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';

import 'package:flutter/material.dart';
import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sotulub_app/core/app.dart';
import 'package:sotulub_app/core/debug/app_bloc_observer.dart';
import 'package:sotulub_app/core/debug/logger.dart';
import 'package:sotulub_app/injection.dart';
import 'package:sotulub_app/presentation/sotulub_app.dart';

const bool buildDevicePreview = false;

void main() {
  runZonedGuarded<Future<void>>(
    () async {
      WidgetsFlutterBinding.ensureInitialized();
      Bloc.observer = AppBlocObserver();

      unawaited(SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]));

      // Load env vars according to flavor in this case dev.env because flavors is not used in this project
      await dotenv.load(fileName: "assets/env/development.env");

      /// injectable initialization
      await configureDependencies();

      runApp(
        DevicePreview(
          enabled: AppEnvState.devicePreviewEnabled,
          builder: (context) => SotulubAppProvided(), // Wrap your app
        ),
      );
    },
    // mb hook sentry later on
    (e, stackTrace) {
      logger.e("[Error] Top level main error", error: e, stackTrace: stackTrace);
      throw e;
    },
  );
}
