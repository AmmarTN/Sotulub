import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:sotulub_app/presentation/common/cubit/language/language_cubit.dart';
import 'package:sotulub_app/presentation/common/widgets/static/pages/driver_home_screen.dart';
import 'package:sotulub_app/presentation/features/bottom_nav_layout_manager.dart/bottom_nav_layout_widget.dart';
import 'package:sotulub_app/presentation/features/splash_page/splash_page.dart';
import 'package:sotulub_app/presentation/sotulub_app.dart';

part 'router.gr.dart';

const int _duration = 300;

@AutoRouterConfig(replaceInRouteName: 'Page,Route')
class AppRouter extends RootStackRouter {
  @override
  RouteType get defaultRouteType => const RouteType.material();
  @override
  final List<AutoRoute> routes = [
    CustomRoute(
      path: '/',
      page: SplashRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      durationInMilliseconds: _duration,
    ),
    CustomRoute(
      page: BottomNavLayoutRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      durationInMilliseconds: _duration,
    ),
    CustomRoute(
      page: DriverHomeRoute.page,
      transitionsBuilder: TransitionsBuilders.fadeIn,
      durationInMilliseconds: _duration,
    ),
  ];

  static Widget localisedLateralTransition(context, animation, secondaryAnimation, child) {
    final isRTL = Localizations.localeOf(context).languageCode == LocaleLanguage.ar.name;
    final transitionBuilder = isRTL ? TransitionsBuilders.slideRight : TransitionsBuilders.slideLeft;

    return transitionBuilder(context, animation, secondaryAnimation, child);
  }
}
