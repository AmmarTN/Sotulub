import 'package:animate_do/animate_do.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';
import 'package:sotulub_app/presentation/common/constants/assets_constants.dart';
import 'package:sotulub_app/presentation/common/widgets/images/app_asset_image.dart';

class MainSplashContent extends StatelessWidget {
  const MainSplashContent({super.key, required this.controller});
  final AnimationController controller;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(MainImageAssetConstants.splashBackground), fit: BoxFit.cover),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            FadeInUp(
              duration: Duration(milliseconds: 800),
              child: MainImageAsset(path: MainImageAssetConstants.sotulubLogo),
            ),
          ],
        ),
      ),
    );
  }
}
