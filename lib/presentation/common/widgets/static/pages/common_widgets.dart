import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/i18n/strings.g.dart';
import 'package:sotulub_app/presentation/common/constants/assets_constants.dart';
import 'package:sotulub_app/presentation/common/routes/router.dart';
import 'package:sotulub_app/presentation/common/theme/app_buttons_theme.dart';
import 'package:sotulub_app/presentation/common/theme/app_text_styles.dart';
import 'package:sotulub_app/presentation/common/utils/bottomSheet/BottomSheetHelper.dart';
import 'package:sotulub_app/presentation/common/widgets/buttons/sb_main_button.dart';
import 'package:sotulub_app/presentation/common/widgets/buttons/sb_text_button.dart';
import 'package:sotulub_app/presentation/common/widgets/checkbox/checkBox_widget.dart';
import 'package:sotulub_app/presentation/common/widgets/fields/main_text_field.dart';
import 'package:sotulub_app/presentation/common/widgets/images/app_asset_image.dart';
import 'package:sotulub_app/presentation/common/widgets/static/pages/driver_home_screen.dart';
import 'package:sotulub_app/presentation/common/widgets/switcher/adaptive_switcher.dart';

class CommonWidgetsPage extends StatelessWidget {
  const CommonWidgetsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF8F8F8),
      appBar: AppBar(title: Text('Common Widgets')),
      body: Column(
        children: [
          Text('Common Widgets'),
          SizedBox(height: 30.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainButton(onPressed: () {}, text: 'Common Widgets'),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainButton(type: MainButtonType.secondaryWhite, onPressed: () {}, text: 'Common Widgets'),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainTextField(hintText: 'Enter your name'),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainCheckboxWidget(onChange: (value) {}, initialState: false),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: AdaptiveSwitcher(initiallyChecked: false, onCheckedChanged: (value) {}),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainButton(
              type: MainButtonType.secondaryWhite,
              onPressed: () {
                BottomSheetHelper.showWidgetBottomSheet(
                  context: context,
                  content: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 22.h),
                    child: Column(
                      children: [
                        Text("Test", style: AppTextStyles(context).px20wBold().toSecondaryBlueColor),
                        SizedBox(height: 20.h),
                        MainImageAsset(path: MainImageAssetConstants.sotulubLogo),
                        SizedBox(height: 40.h),
                        MainButton(onPressed: () {}, text: t.common.save),
                      ],
                    ),
                  ),
                  isDismissible: true,
                  textFieldKeepFocus: false,
                );
              },
              text: 'Common Widgets',
            ),
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainButton(
              type: MainButtonType.secondaryWhite,
              onPressed: () {
                context.router.push(DriverHomeRoute());
              },
              text: 'Chauffeurs',
            ),
          ),
        ],
      ),
    );
  }
}
