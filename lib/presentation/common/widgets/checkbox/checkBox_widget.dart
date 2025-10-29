import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/widgets/checkbox/custom_checkbox.dart';

class MainCheckboxWidget extends StatefulWidget {
  final bool? initialState;
  final ValueChanged<bool> onChange;
  final bool checkable;
  final bool uncheckable;
  final bool radio;
  final bool enabled;
  final Color? fillColor;
  final Color? uncheckedFillColor;

  const MainCheckboxWidget({
    super.key,
    this.initialState = false,
    required this.onChange,
    this.checkable = true,
    this.uncheckable = true,
    this.radio = false,
    this.enabled = true,
    this.fillColor,
    this.uncheckedFillColor,
  });
  @override
  _MainCheckboxWidgetState createState() => _MainCheckboxWidgetState();
}

class _MainCheckboxWidgetState extends State<MainCheckboxWidget> {
  bool? currentState = false;
  @override
  void initState() {
    super.initState();
    currentState = widget.initialState;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30.sp,
      width: 30.sp,
      child: MyCustomCheckBox(
        checkBoxSize: 18.sp,
        checkedIcon: Icons.check,
        borderRadius: widget.radio ? 50 : 4.r,
        checkable: widget.checkable,
        uncheckable: widget.uncheckable,
        checkedFillColor: widget.fillColor ?? AppColors.mainGreenColor,
        checkedIconColor: Colors.white,
        uncheckedIconColor: AppColors.textB9BlueColor,
        uncheckedIcon: null,
        uncheckedFillColor: Colors.transparent,
        borderColor: Color(0xFF9D9D9D),

        borderWidth: 1.25.sp,
        shouldShowBorder: true,
        value: currentState,
        onChanged: (value) {
          setState(() {
            currentState = value;
          });
          widget.onChange(value);
        },
      ),
    );
  }
}
