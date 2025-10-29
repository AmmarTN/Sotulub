import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';

// English font families
enum EnglishFontFamily {
  sfpro, // Default font
  inter, // Second font option
}

extension CustomTextStyles on TextStyle {
  /// Font Family
  /// Latin
  // SF Pro
  /// Latin - SF Pro (default)
  TextStyle get toEnglishSFProFont =>
      copyWith(fontSize: fontSize, fontWeight: fontWeight, color: color, letterSpacing: 0.0, fontFamily: 'sfpro');

  /// Latin - Inter
  TextStyle get toEnglishInterFont =>
      GoogleFonts.inter(fontSize: fontSize, fontWeight: fontWeight, color: color, letterSpacing: 0.0);

  /// Arabic
  TextStyle get toArabicFont => GoogleFonts.almarai(fontSize: fontSize, fontWeight: fontWeight, color: color);

  /// Text Color
  TextStyle get toPrimaryWhiteColor => copyWith(color: AppColors.whiteColor);
  TextStyle get toRamliColor => copyWith(color: AppColors.ramliColor);
  TextStyle get toPrimaryGreyColor => copyWith(color: AppColors.primaryGreyA7Color);
  TextStyle get toPrimaryRedColor => copyWith(color: AppColors.secondaryBlueColor);
  TextStyle get toTextB9BlueColor => copyWith(color: AppColors.textB9BlueColor);
  TextStyle get toPrimaryBlueColor => copyWith(color: AppColors.primaryBlueColor);
  TextStyle get toPrimaryBlackishColor => copyWith(color: AppColors.primaryBlackishColor);
  TextStyle get toTextThirdBlueColor => copyWith(color: AppColors.textThirdBlueColor);
  TextStyle get toPinkLightEEColor => copyWith(color: AppColors.pinkLightEEColor);
  TextStyle get toWhiteColor => copyWith(color: AppColors.whiteColor);
  TextStyle get toBlackColor => copyWith(color: AppColors.blackColor);
  TextStyle get toSecondaryBlueColor => copyWith(color: AppColors.secondaryBlueColor);
}

class TextStylesManager {
  static TextTheme getAppTextTheme({required bool isArabic}) {
    TextTheme defaultTextTheme = isArabic
        ? GoogleFonts.almaraiTextTheme()
        : const TextTheme().copyWith(labelSmall: TextStyle().toEnglishSFProFont);
    return defaultTextTheme;
  }
}

class AppTextStyles {
  final BuildContext context;
  late final bool isArabic;
  AppTextStyles(this.context) {
    final locale = Localizations.localeOf(context);
    isArabic = locale.languageCode == 'ar';
  }

  TextStyle _getStyle(double fontSize, FontWeight fontWeight, {EnglishFontFamily? englishFontFamily}) {
    if (isArabic) {
      return GoogleFonts.almarai(fontSize: fontSize.sp, fontWeight: fontWeight);
    } else {
      // Use specified English font family or default to SF Pro
      final fontFamily = englishFontFamily ?? EnglishFontFamily.sfpro;

      switch (fontFamily) {
        case EnglishFontFamily.sfpro:
          return TextStyle().toEnglishSFProFont.copyWith(fontSize: fontSize.sp, fontWeight: fontWeight);
        case EnglishFontFamily.inter:
          return GoogleFonts.inter(fontSize: fontSize.sp, fontWeight: fontWeight, letterSpacing: 0);
      }
    }
  }

  // px10
  TextStyle px10wRegular() => _getStyle(10, FontWeight.w400);
  TextStyle px10wMedium() => _getStyle(10, FontWeight.w500);
  TextStyle px10wSemiBold() => _getStyle(10, FontWeight.w600);
  TextStyle px10wBold() => _getStyle(10, FontWeight.w700);
  // px11
  TextStyle px11wRegular() => _getStyle(11, FontWeight.w400);
  TextStyle px11wMedium() => _getStyle(11, FontWeight.w500);
  TextStyle px11wSemiBold() => _getStyle(11, FontWeight.w600);
  TextStyle px11wBold() => _getStyle(11, FontWeight.w700);

  // px12
  TextStyle px12wRegular() => _getStyle(12, FontWeight.w400);
  TextStyle px12wMedium() => _getStyle(12, FontWeight.w500);
  TextStyle px12wSemiBold() => _getStyle(12, FontWeight.w600);
  TextStyle px12wBold() => _getStyle(12, FontWeight.w700);
  // px12
  TextStyle px13wRegular() => _getStyle(13, FontWeight.w400);
  TextStyle px13wMedium() => _getStyle(13, FontWeight.w500);
  TextStyle px13wSemiBold() => _getStyle(13, FontWeight.w600);
  TextStyle px13wBold() => _getStyle(13, FontWeight.w700);
  // px14
  TextStyle px14wRegular() => _getStyle(14, FontWeight.w400);
  TextStyle px14wMedium() => _getStyle(14, FontWeight.w500);
  TextStyle px14wSemiBold() => _getStyle(14, FontWeight.w600);
  TextStyle px14wBold() => _getStyle(14, FontWeight.w700);
  // px14.7
  TextStyle px14_7wRegular() => _getStyle(14.7, FontWeight.w400);
  TextStyle px14_7wMedium() => _getStyle(14.7, FontWeight.w500);
  TextStyle px14_7wSemiBold() => _getStyle(14.7, FontWeight.w600);
  TextStyle px14_7wBold() => _getStyle(14.7, FontWeight.w700);
  // px15
  TextStyle px15wRegular() => _getStyle(15, FontWeight.w400);
  TextStyle px15wMedium() => _getStyle(15, FontWeight.w500);
  TextStyle px15wSemiBold() => _getStyle(15, FontWeight.w600);
  TextStyle px15wBold() => _getStyle(15, FontWeight.w700);
  // px16
  TextStyle px16wRegular() => _getStyle(16, FontWeight.w400);
  TextStyle px16wMedium() => _getStyle(16, FontWeight.w500);
  TextStyle px16wSemiBold() => _getStyle(16, FontWeight.w600);
  TextStyle px16wBold() => _getStyle(16, FontWeight.w700);
  // px18
  TextStyle px18wRegular() => _getStyle(18, FontWeight.w400);

  TextStyle px18wSemiBold() => _getStyle(18, FontWeight.w600);
  TextStyle px18wBold() => _getStyle(18, FontWeight.w700);
  // px17
  TextStyle px17wRegular() => _getStyle(17, FontWeight.w400);

  TextStyle px17wSemiBold() => _getStyle(17, FontWeight.w600);
  TextStyle px17wBold() => _getStyle(17, FontWeight.w700);

  // px19
  TextStyle px19wRegular() => _getStyle(19, FontWeight.w400);
  TextStyle px19wMedium() => _getStyle(19, FontWeight.w500);
  TextStyle px19wSemiBold() => _getStyle(19, FontWeight.w600);
  TextStyle px19wBold() => _getStyle(19, FontWeight.w700);
  // px20
  TextStyle px20wRegular() => _getStyle(20, FontWeight.w400);
  TextStyle px20wMedium() => _getStyle(20, FontWeight.w500);
  TextStyle px20wSemiBold() => _getStyle(20, FontWeight.w600);
  TextStyle px20wBold() => _getStyle(20, FontWeight.w700);
  // px22
  TextStyle px22wRegular() => _getStyle(22, FontWeight.w400);
  TextStyle px22wMedium() => _getStyle(22, FontWeight.w500);
  TextStyle px22wSemiBold() => _getStyle(22, FontWeight.w600);
  TextStyle px22wBold() => _getStyle(22, FontWeight.w700);
  // px24
  TextStyle px24wRegular() => _getStyle(24, FontWeight.w400);
  TextStyle px24wMedium() => _getStyle(24, FontWeight.w500);

  TextStyle px24wSemiBold() => _getStyle(24, FontWeight.w600);

  TextStyle px24wBold() => _getStyle(24, FontWeight.w700);

  // px28
  TextStyle px28wRegular() => _getStyle(28, FontWeight.w400);
  TextStyle px28wMedium() => _getStyle(28, FontWeight.w500);
  TextStyle px28wSemiBold() => _getStyle(28, FontWeight.w600);
  TextStyle px28wBold() => _getStyle(28, FontWeight.w700);
  // px32
  TextStyle px32wMedium() => _getStyle(32, FontWeight.w500);

  TextStyle px32wSemiBold() => _getStyle(32, FontWeight.w600);

  TextStyle px32wBold() => _getStyle(32, FontWeight.w700);
  // px44.75
  TextStyle px44_75wBold() => _getStyle(44.75, FontWeight.w700);

  // ===== NEW METHODS WITH FONT FAMILY SELECTION =====
  // These methods allow you to specify which English font family to use
  // while maintaining backward compatibility with existing methods above

  // px10 with font selection
  TextStyle px10wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(10, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px10wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(10, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px10wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(10, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px10wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(10, FontWeight.w700, englishFontFamily: fontFamily);

  // px11 with font selection
  TextStyle px11wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(11, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px11wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(11, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px11wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(11, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px11wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(11, FontWeight.w700, englishFontFamily: fontFamily);

  // px12 with font selection
  TextStyle px12wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(12, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px12wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(12, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px12wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(12, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px12wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(12, FontWeight.w700, englishFontFamily: fontFamily);

  // px13 with font selection
  TextStyle px13wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(13, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px13wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(13, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px13wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(13, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px13wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(13, FontWeight.w700, englishFontFamily: fontFamily);

  // px14 with font selection (most commonly used)
  TextStyle px14wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px14wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px14wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px14wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14, FontWeight.w700, englishFontFamily: fontFamily);

  // px14.7 with font selection
  TextStyle px14_7wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14.7, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px14_7wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14.7, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px14_7wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14.7, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px14_7wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(14.7, FontWeight.w700, englishFontFamily: fontFamily);

  // px15 with font selection
  TextStyle px15wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(15, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px15wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(15, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px15wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(15, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px15wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(15, FontWeight.w700, englishFontFamily: fontFamily);

  // px16 with font selection
  TextStyle px16wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(16, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px16wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(16, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px16wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(16, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px16wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(16, FontWeight.w700, englishFontFamily: fontFamily);

  // px17 with font selection
  TextStyle px17wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(17, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px17wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(17, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px17wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(17, FontWeight.w700, englishFontFamily: fontFamily);

  // px18 with font selection
  TextStyle px18wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(18, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px18wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(18, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px18wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(18, FontWeight.w700, englishFontFamily: fontFamily);

  // px19 with font selection
  TextStyle px19wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(19, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px19wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(19, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px19wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(19, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px19wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(19, FontWeight.w700, englishFontFamily: fontFamily);

  // px20 with font selection
  TextStyle px20wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(20, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px20wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(20, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px20wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(20, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px20wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(20, FontWeight.w700, englishFontFamily: fontFamily);

  // px22 with font selection
  TextStyle px22wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(22, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px22wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(22, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px22wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(22, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px22wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(22, FontWeight.w700, englishFontFamily: fontFamily);

  // px24 with font selection
  TextStyle px24wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(24, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px24wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(24, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px24wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(24, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px24wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(24, FontWeight.w700, englishFontFamily: fontFamily);

  // px28 with font selection
  TextStyle px28wRegularWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(28, FontWeight.w400, englishFontFamily: fontFamily);
  TextStyle px28wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(28, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px28wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(28, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px28wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(28, FontWeight.w700, englishFontFamily: fontFamily);

  // px32 with font selection
  TextStyle px32wMediumWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(32, FontWeight.w500, englishFontFamily: fontFamily);
  TextStyle px32wSemiBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(32, FontWeight.w600, englishFontFamily: fontFamily);
  TextStyle px32wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(32, FontWeight.w700, englishFontFamily: fontFamily);

  // px44.75 with font selection
  TextStyle px44_75wBoldWithFont([EnglishFontFamily? fontFamily]) =>
      _getStyle(44.75, FontWeight.w700, englishFontFamily: fontFamily);
}
