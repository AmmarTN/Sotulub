import 'package:google_fonts/google_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/core/extensions/context_extensions.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/theme/app_text_styles.dart';
import 'package:sotulub_app/presentation/common/widgets/images/app_svg_image.dart';

class BNavBarItem extends StatelessWidget {
  final String unselectedPic;
  final String selectedPic;
  final bool selected;
  final String label;

  const BNavBarItem({
    super.key,
    required this.unselectedPic,
    required this.selectedPic,
    required this.selected,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: 8.h),
        AnimatedOpacity(
          duration: Duration(milliseconds: 250),
          opacity: selected ? 1.0 : 0.0,
          curve: Curves.ease,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 250),
            curve: Curves.ease,
            width: selected ? 53.w : 0,
            height: 2.h,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(8.r))),
          ),
        ),

        SizedBox(height: 8.h),
        MainSvgImage(path: selected ? selectedPic : unselectedPic, height: 24.h, width: 24.h),
        SizedBox(height: 6.h),
        selected
            ? Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles(
                  context,
                ).px12wRegularWithFont(EnglishFontFamily.sfpro).copyWith(color: AppColors.whiteColor),
              )
            : Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: AppTextStyles(context)
                    .px12wRegularWithFont(EnglishFontFamily.sfpro)
                    .copyWith(color: Color(0xFF80A69D), letterSpacing: !context.isArabic ? 0.0 : null),
              ),
      ],
    );
  }
}

class BNavBarItemSelected extends StatelessWidget {
  final String unselectedPic;
  final String selectedPic;
  final String label;

  const BNavBarItemSelected({super.key, required this.unselectedPic, required this.selectedPic, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        AnimatedOpacity(
          duration: Duration(milliseconds: 250),
          opacity: 1.0,
          curve: Curves.ease,
          child: AnimatedContainer(
            duration: Duration(milliseconds: 250),
            curve: Curves.ease,
            width: 53.w,
            height: 2.h,
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.all(Radius.circular(8.r))),
          ),
        ),
        SizedBox(height: 8.h),
        Center(
          child: MainSvgImage(path: selectedPic, height: 24.h, width: 24.h),
        ),
        SizedBox(height: 6.h),
        Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: TextAlign.center,
          style: AppTextStyles(context).px10wSemiBold().copyWith(color: AppColors.annebiRedColor),
        ),
        SizedBox(height: 4.h),
      ],
    );
  }
}
