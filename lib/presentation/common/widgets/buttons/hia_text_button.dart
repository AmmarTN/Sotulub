import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:sotulub_app/presentation/common/constants/assets_constants.dart';
import 'package:sotulub_app/presentation/common/theme/app_buttons_theme.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/theme/app_text_styles.dart';

enum MainBottonType {
  mainBlue,
  secondaryBlueBorder,
  transparentBorderless,
  mainPink,
  thirdRed,
  social,
  declineRed,
  acceptGreen,
}

class MainTextButton extends StatelessWidget {
  final Function onPressed;
  final double? width;
  final double? height;
  final String? text;
  final TextStyle? textStyle;
  final MainButtonType type;
  final Widget? child;
  final bool isLoading;
  final bool disabled;
  const MainTextButton({
    super.key,
    required this.onPressed,
    this.width,
    this.height,
    this.text,
    this.textStyle,
    this.type = MainButtonType.mainGreen,
    this.child,
    this.isLoading = false,
    this.disabled = false,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height ?? 40.h,
      child: TextButton(
        style: AppButtonsTheme.getButtonTheme(type: type),
        onPressed: () {
          if (!isLoading && !disabled) {
            onPressed();
          }
        },
        child: Center(
          child: isLoading
              ? type == MainBottonType.mainPink || type == MainBottonType.thirdRed
                    ? Transform.scale(
                        scale: 2,
                        child: ColorFiltered(
                          colorFilter: ColorFilter.mode(AppColors.whiteColor, BlendMode.srcATop),
                          child: Image.asset(MainImageAssetConstants.sotulubLogo),
                        ),
                      )
                    : Transform.scale(scale: 2, child: Image.asset(MainImageAssetConstants.sotulubLogo))
              : child ??
                    Text(
                      text!,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style:
                          textStyle ??
                          AppTextStyles(context).px14wBold().copyWith(
                            color:
                                type == MainBottonType.mainBlue ||
                                    type == MainBottonType.mainPink ||
                                    type == MainBottonType.thirdRed ||
                                    type == MainBottonType.acceptGreen ||
                                    type == MainBottonType.declineRed
                                ? AppColors.whiteColor
                                : type == MainBottonType.secondaryBlueBorder
                                ? AppColors.textThirdBlueColor
                                : type == MainBottonType.transparentBorderless
                                ? AppColors.textB9BlueColor
                                : AppColors.blackColor,
                          ),
                    ),
        ),
      ),
    );
  }
}
