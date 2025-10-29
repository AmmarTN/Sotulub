import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sotulub_app/core/app.dart';
import 'package:sotulub_app/i18n/strings.g.dart';
import 'package:sotulub_app/injection.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/presentation/common/cubit/language/language_cubit.dart';
import 'package:sotulub_app/presentation/common/routes/router.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/theme/app_text_styles.dart';
import 'package:sotulub_app/presentation/common/theme/app_theme_data.dart';
import 'package:sotulub_app/presentation/common/widgets/scroll_behaviors/scroll_glow_indicator_disabler.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:sotulub_app/presentation/features/splash_page/cubit/mobile_app_settings_cubit.dart';

class SotulubAppProvided extends StatelessWidget {
  const SotulubAppProvided({super.key});


  @override
  Widget build(BuildContext context) {
    return TranslationProvider(
      child: MultiBlocProvider(
        providers: [
          BlocProvider<LanguageCubit>(lazy: false, create: (context) => getIt<LanguageCubit>()..setLanguage()),
          BlocProvider(create: (context) => getIt<MobileAppSettingsCubit>()..checkAppSettings()),
          /*BlocProvider(create: (context) => getIt<AuthCubit>()),
          BlocProvider(create: (context) => getIt<UserProfileCubit>()),
          BlocProvider(create: (context) => getIt<PublicDataCubit>()),
          BlocProvider(create: (context) => getIt<BottomNavbarCubit>()),
          BlocProvider(lazy: false, create: (context) => getIt<SignInUpCubit>()..initCubit()),
          BlocProvider(create: (context) => getIt<PassengerHomeCubit>()),
          BlocProvider(create: (context) => getIt<GreeterHomeCubit>()),
          BlocProvider(create: (context) => getIt<AppNotificationCubit>()),
          BlocProvider(create: (context) => getIt<DeepLinkCubit>()),
          BlocProvider(create: (context) => getIt<TripCubit>()),
          BlocProvider(create: (context) => getIt<WebSocketCubit>()),*/
        ],
        child: SotulubApp(),
      ),
    );
  }
}

class SotulubApp extends StatelessWidget {
  const SotulubApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LocaleLanguage>(
      builder: (context, localLang) {
        return ScreenUtilInit(
          designSize: const Size(375, 831),
          useInheritedMediaQuery: true,
          minTextAdapt: true,
          builder: (context, _) => MaterialApp.router(
            useInheritedMediaQuery: AppEnvState.devicePreviewEnabled,
            routerConfig: getIt<AppRouter>().config(),
            debugShowCheckedModeBanner: false,
            title: 'Sotulub',
            builder: (context, child) {
              return DevicePreview.appBuilder(
                  context,
                  ScrollConfiguration(
                    behavior: NoGlowBehavior(),
                    child: (AppEnvState.isProd)
                        ? child!
                        : Banner(
                            location: BannerLocation.bottomEnd,
                            message: "Dev",
                            color: AppColors.red85Color,
                            textStyle: AppTextStyles(context).px10wBold().toPrimaryWhiteColor,
                            child: child,
                          ),
                  ));
            },
            theme: AppThemeData.getAppThemeData(language: localLang, context: context),
            locale: AppEnvState.devicePreviewEnabled
                ? DevicePreview.locale(context)
                : TranslationProvider.of(context).flutterLocale,
            supportedLocales: AppLocaleUtils.supportedLocales,
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate
            ],
          ),
        );
      },
    );
  }
}

class MenuScreen extends StatelessWidget {
  final String title;
  const MenuScreen({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundLightPurple,
      body: SafeArea(
        child: CustomScrollView(slivers: [SliverFillRemaining(child: Center(child: Text(title)))]),
      ),
    );
  }
}
