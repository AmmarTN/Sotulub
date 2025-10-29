import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sotulub_app/presentation/common/routes/router.dart';
import 'package:sotulub_app/presentation/features/splash_page/contents/hia_splash_content.dart';
import 'package:sotulub_app/presentation/features/splash_page/cubit/mobile_app_settings_cubit.dart';

const _splashAnimationDuration = Duration(seconds: 5);

enum NotificationType { noInternet, serverMaintenance, appUpdate, homeData }

@RoutePage()
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SplashContent();
  }
}

class SplashContent extends StatefulWidget {
  const SplashContent({super.key});

  @override
  State<SplashContent> createState() => _SplashContentState();
}

class _SplashContentState extends State<SplashContent> with SingleTickerProviderStateMixin {
  bool splashFlag = false;
  bool appSettingsPassFlag = false;
  // bool internetConnectedFlag = false;
  bool authenticating = false;
  bool homeDataFlag = false;
  bool profileFlag = false;
  bool? isPassenger;
  late AnimationController animationController;
  @override
  void initState() {
    super.initState();

    animationController = AnimationController(vsync: this, duration: Duration(milliseconds: 500), value: 1.0);
    animationController.addStatusListener((status) {
      print(
        "splashFlag = $splashFlag| appSettingsPassFlag = $appSettingsPassFlag | authenticating = $authenticating | profileFlag = $profileFlag | homeDataFlag = $homeDataFlag | ",
      );

      if (status == AnimationStatus.dismissed) {
        if (splashFlag &&
            // internetConnectedFlag &&
            appSettingsPassFlag
        //!authenticating &&
        // profileFlag &&
        // homeDataFlag
        ) {
          /*final isAuthed = context.read<AuthCubit>().state is Authenticated;
          if (isAuthed) {
            context.router.replace(BottomNavLayoutRoute(isPassenger: isPassenger ?? false));
          } else {
            context.router.replace(WifiConnectivityRoute());
          }*/
          context.router.replace(BottomNavLayoutRoute());
        }
      }
    });
    Future.delayed(_splashAnimationDuration, () {
      splashFlag = true;
      _goToRoute();
    });
  }

  _goToRoute() {
    // log("splashFlag = $splashFlag | internetConnectedFlag = $internetConnectedFlag | appSettingsPassFlag = $appSettingsPassFlag | authenticating = $authenticating | profileFlag = $profileFlag | homeDataFlag = $homeDataFlag | ");

    if (splashFlag
        // && internetConnectedFlag
        &&
        appSettingsPassFlag //&&
    // !authenticating &&
    //profileFlag &&
    // homeDataFlag
    ) {
      // context.router.replace(const CommonWidgetsRoute());
      // context.router.replace(const WifiConnectRoute());
      //context.router.replace(BottomNavLayoutRoute());
      // context.router.replace(const WifiConnectivityRoute());
      animationController.reverse(from: 1.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<MobileAppSettingsCubit, MobileAppSettingsState>(
          listener: (context, state) {
            if (state is NoInternetConnectionState) {
              setState(() {
                appSettingsPassFlag = true;
              });
              /*BottomSheetHelper.showAppStartupNotificationSheet(
                  context: context, notification: NotificationType.noInternet);*/
            } else if (state is AppMaintenance) {
              setState(() {
                appSettingsPassFlag = true;
              });
              /*BottomSheetHelper.showAppStartupNotificationSheet(
                  context: context, notification: NotificationType.serverMaintenance);*/
            } else if (state is AppUpdate) {
              setState(() {
                appSettingsPassFlag = true;
              });
              /*BottomSheetHelper.showAppStartupNotificationSheet(
                  context: context, notification: NotificationType.appUpdate);*/
            } else if (state is AppSettingsReady) {
              setState(() {
                appSettingsPassFlag = true;
              });
              // auth check
              //context.read<AuthCubit>().requestAuthCheck();

              // initial fetches independent of AuthState
              //context.read<PublicDataCubit>().getInitialPublicFetches();
            }
          },
        ),
        /* BlocListener<AuthCubit, AuthState>(
          listener: (context, state) {
            if (state is Authenticated) {
              setState(() {
                authenticating = false;
              });

              // fetch current profile
              context.read<UserProfileCubit>().getAccountCurrentProfile();
            } else if (state is Unauthenticated) {
              // logout or request auth check
              setState(() {
                authenticating = false;
                profileFlag = true;
                homeDataFlag = true;
              });
            } else if (state is Checking) {
              setState(() {
                authenticating = true;
              });
            }
            _goToRoute();
          },
        ),*/
        /*BlocListener<UserProfileCubit, UserProfileState>(
          listener: (context, state) {
            if (state.mainStatus == MainStatus.loaded) {
              setState(() {
                profileFlag = true;
                isPassenger = state.currentProfile!.roleName == ProfileType.passenger;
              });

              if (state.currentProfile!.roleName == ProfileType.passenger) {
                context.read<PassengerHomeCubit>().getUserCurrentJourney();
                context.read<PassengerHomeCubit>().getGreetersList();
              } else {
                context.read<GreeterHomeCubit>().getUserCurrentJourney();
              }
            } else if (state.mainStatus == MainStatus.failure) {
              context.read<AuthCubit>().logOut();
            }
            _goToRoute();
          },
        ),*/
        /* BlocListener<PassengerHomeCubit, PassengerHomeState>(
          listener: (context, state) {
            if (state.status?.action == CubitAction.getUserCurrentJourney) {
              if (state.status?.statusType == CubitStatusType.failure) {
                BottomSheetHelper.showAppStartupNotificationSheet(
                    context: context, notification: NotificationType.homeData);
              } else if (state.status?.statusType == CubitStatusType.success) {
                setState(() {
                  homeDataFlag = true;
                });
              }
            }
            _goToRoute();
          },
        ),*/
        /*BlocListener<GreeterHomeCubit, GreeterHomeState>(
          listener: (context, state) {
            if (state.status?.action == CubitAction.getUserCurrentJourney) {
              if (state.status?.statusType == CubitStatusType.failure) {
                BottomSheetHelper.showAppStartupNotificationSheet(
                    context: context, notification: NotificationType.homeData);
              } else if (state.status?.statusType == CubitStatusType.success) {
                setState(() {
                  homeDataFlag = true;
                });
              }
            }
            _goToRoute();
          },
        ),*/
      ],
      child: MainSplashContent(controller: animationController),
    );
  }
}
