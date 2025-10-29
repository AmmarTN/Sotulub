import 'dart:io';
import 'package:auto_route/auto_route.dart';
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/i18n/strings.g.dart';
import 'package:sotulub_app/injection.dart';
import 'package:sotulub_app/presentation/common/constants/assets_constants.dart';
import 'package:sotulub_app/presentation/common/cubit/bottom_nav_bar/bottom_nav_bar_cubit.dart';
import 'package:sotulub_app/presentation/common/widgets/static/pages/common_widgets.dart';
import 'package:sotulub_app/presentation/features/bottom_nav_layout_manager.dart/models/tabItem.dart';
import 'package:sotulub_app/presentation/features/splash_page/splash_page.dart';
import 'widgets/BottomNavLayoutResources/layout.dart';
import 'widgets/BottomNavLayoutResources/page_stack.dart';
import 'widgets/CustomRowBottomNavBar.dart/CustomRowBottomNavBar.dart';

@RoutePage()
class BottomNavLayoutPage extends StatefulWidget {
  const BottomNavLayoutPage({super.key});

  @override
  State<BottomNavLayoutPage> createState() => _BottomNavLayoutPageState();
}

class _BottomNavLayoutPageState extends State<BottomNavLayoutPage> {
  final myPageStack = getIt<ReorderToFrontPageStack>();
  late String userId;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Platform.isIOS ? Colors.white : Colors.black,
      child: SafeArea(
        top: false,
        bottom: false,
        minimum: const EdgeInsets.only(bottom: 0),
        child: WillPopScope(
          onWillPop: () {
            if (myPageStack.stack.length == 1) return Future.value(false);
            if (myPageStack.peek() == 0) {
              myPageStack.stack.clear();
              return Future.value(false);
            }
            return Future.value(true);
          },
          child: BottomNavLayoutContent(myPageStack: myPageStack),
        ),
      ),
    );
  }
}

class BottomNavLayoutContent extends StatelessWidget {
  const BottomNavLayoutContent({super.key, required this.myPageStack});
  final ReorderToFrontPageStack myPageStack;

  _passengerMap(int currentIndex) {
    return [
      MainTabItem(
        selected: currentIndex == 0,
        selectedPic: MainSvgImageConstants.homeSelectedIcon,
        unselectedPic: MainSvgImageConstants.homeUnselectedIcon,
        label: t.nav_bar_items.home,
      ),
      MainTabItem(
        selected: currentIndex == 1,
        selectedPic: MainSvgImageConstants.chauffeursSelectedIcon,
        unselectedPic: MainSvgImageConstants.chauffeursUnselectedIcon,
        label: t.nav_bar_items.journey,
      ),
      MainTabItem(
        selected: currentIndex == 2,
        selectedPic: MainSvgImageConstants.trucksSelectedIcon,
        unselectedPic: MainSvgImageConstants.trucksUnselectedIcon,
        label: t.nav_bar_items.sharing,
      ),
      MainTabItem(
        selected: currentIndex == 3,
        selectedPic: MainSvgImageConstants.vouchersSelectedIcon,
        unselectedPic: MainSvgImageConstants.vouchersUnselectedIcon,
        label: t.nav_bar_items.track,
      ),
      MainTabItem(
        selected: currentIndex == 4,
        selectedPic: MainSvgImageConstants.chauffeursSelectedIcon,
        unselectedPic: MainSvgImageConstants.chauffeursUnselectedIcon,
        label: t.nav_bar_items.profile,
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return BottomNavLayout(
      pages: [
        (navKey) => const CommonWidgetsPage(),
        (navKey) => const SplashPage(),

        // (navKey) => const CommonWidgetsPage(),
      ],
      bottomNavigationBar: (currentIndex, onTap) {
        return CustomRowBottomNavBar(
          backgroundColor: Color(0xFF1D6957),
          currentIndex: currentIndex,
          topBorderRadius: 24.r,
          height: 100.h,
          tabItems: _passengerMap(currentIndex),
          onItemTap: (index) {
            onTap(index);
          },
        );
      },
      savePageState: true,
      lazyLoadPages: true,
      pageStack: myPageStack,
      extendBody: true,
      resizeToAvoidBottomInset: false,
    );
  }
}
