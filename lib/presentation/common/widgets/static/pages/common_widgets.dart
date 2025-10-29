import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/presentation/common/theme/app_buttons_theme.dart';
import 'package:sotulub_app/presentation/common/utils/bottomSheet/BottomSheetHelper.dart';
import 'package:sotulub_app/presentation/common/widgets/buttons/hia_main_button.dart';
import 'package:sotulub_app/presentation/common/widgets/checkbox/checkBox_widget.dart';
import 'package:sotulub_app/presentation/common/widgets/fields/main_text_field.dart';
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
                  content: Container(color: Colors.red, height: double.infinity, width: double.infinity),
                  isDismissible: true,
                  textFieldKeepFocus: false,
                );
              },
              text: 'Common Widgets',
            ),
          ),
        ],
      ),
    );
  }
}
