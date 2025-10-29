import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/utils/general_utils.dart';
import 'package:sotulub_app/presentation/common/widgets/buttons/hia_text_button.dart';

enum MainButtonType { mainGreen, secondaryWhite }

class AppButtonsTheme {
  static final blueBorderlessButtonStyle = ButtonStyle(
    // minimumSize: MaterialStateProperty.all<Size>(Size(double.infinity, 44.h)),
    overlayColor: WidgetStateProperty.all<Color>(AppColors.whiteColor.withValues(alpha: .25)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryBlueColor),
    backgroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryBlueColor),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.zero),
    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(borderRadius: GeneralUtils.defaultBorderRadius(radius: 15.r)),
    ),
  );

  static final secondaryBlueBorderButtonStyle = blueBorderlessButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.secondaryBlueColor.withValues(alpha: .08)),
    foregroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    side: WidgetStateProperty.all<BorderSide>(const BorderSide(width: 1, color: AppColors.secondaryBlueColor)),
  );
  static final mainPinkButtonStyle = blueBorderlessButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.whiteColor.withValues(alpha: 0.5)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.pinkLightEEColor),
    backgroundColor: WidgetStateProperty.all<Color>(AppColors.pinkLightEEColor),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.zero),
  );

  static final transparentBorderlessButtonStyle = secondaryBlueBorderButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.pinkLightEEColor.withValues(alpha: .10)),
    side: WidgetStateProperty.all<BorderSide>(const BorderSide(width: 1, color: Colors.transparent)),
  );

  static final thirdRedButtonStyle = blueBorderlessButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.greyLightEEEColor.withValues(alpha: 0.5)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryRedColor),
    backgroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryRedColor),
  );

  static final socialButtonStyle = blueBorderlessButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.greyLightEEEColor),
    foregroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    side: WidgetStateProperty.all<BorderSide>(const BorderSide(width: 1, color: AppColors.whiteColor)),
  );

  static final acceptButtonStyle = blueBorderlessButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.greyLightEEEColor),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.successColor),
    backgroundColor: WidgetStateProperty.all<Color>(AppColors.successColor),
  );
  static final declineButtonStyle = blueBorderlessButtonStyle.copyWith(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.greyLightEEEColor),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryGradientRedColor),
    backgroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryGradientRedColor),
  );

  // New Button Styles for Figma Design
  static final mainGreenButtonStyle = ButtonStyle(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.whiteColor.withValues(alpha: .25)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.whiteColor),
    backgroundColor: WidgetStateProperty.all<Color>(AppColors.mainGreenColor),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h)),
    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
        side: const BorderSide(width: 1, color: AppColors.mainGreenColor),
      ),
    ),
    elevation: WidgetStateProperty.all<double>(0),
    shadowColor: WidgetStateProperty.all<Color>(Color(0xFF0D7F62)),
  );

  static final secondaryWhiteButtonStyle = ButtonStyle(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.greyLightEEEColor.withValues(alpha: .1)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.primaryGreyA7Color),
    backgroundColor: WidgetStateProperty.all<Color>(Colors.white),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h)),
    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.r),
        side: const BorderSide(width: 1, color: Color(0xFFE1E4EA)),
      ),
    ),
    elevation: WidgetStateProperty.all<double>(0),
  );

  static final transparentPinkButtonStyle = ButtonStyle(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.hiaPinkSecondaryColor.withValues(alpha: .1)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.hiaPinkSecondaryColor),
    backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h)),
    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100.r),
        side: const BorderSide(width: 1, color: AppColors.hiaPinkSecondaryColor),
      ),
    ),
    elevation: WidgetStateProperty.all<double>(0),
  );
  static final transparentBlueButtonStyle = ButtonStyle(
    overlayColor: WidgetStateProperty.all<Color>(AppColors.secondaryBlueColor.withValues(alpha: .1)),
    foregroundColor: WidgetStateProperty.all<Color>(AppColors.secondaryBlueColor),
    backgroundColor: WidgetStateProperty.all<Color>(Colors.transparent),
    padding: WidgetStateProperty.all<EdgeInsetsGeometry>(EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h)),
    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100.r),
        side: const BorderSide(width: 1, color: AppColors.secondaryBlueColor),
      ),
    ),
    elevation: WidgetStateProperty.all<double>(0),
  );

  static ButtonStyle getButtonTheme({required MainButtonType type}) {
    switch (type) {
      case MainButtonType.mainGreen:
        return mainGreenButtonStyle;
      case MainButtonType.secondaryWhite:
        return secondaryWhiteButtonStyle;
    }
  }
}
