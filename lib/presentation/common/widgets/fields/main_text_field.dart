import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sotulub_app/presentation/common/theme/app_colors.dart';
import 'package:sotulub_app/presentation/common/theme/app_text_styles.dart';

final textFieldEnabledBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: Color(0xFFF2F2F2), width: 1.w));
final textFieldFocusedBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: Color(0xFFF2F2F2), width: 1.w));
final textFieldErrorBorder = OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(color: AppColors.hiaErrorBorderColor, width: 1.w));

class MainTextField extends StatefulWidget {
  const MainTextField({
    super.key,
    this.hintText,
    this.prefixWidget,
    this.suffixWidget,
    this.controller,
    this.hintStyle,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
    this.focusNode,
    this.textInputType = TextInputType.text,
    this.obscure = false,
    this.widePrefix = false,
    this.validator,
    this.autovalidateMode,
    this.onChanged,
    this.maxLines = 1,
    this.inputFormatters,
    this.fillColor,
    this.textAlign,
    this.inputBorder,
    this.contentPadding,
    this.textStyle,
    this.textAlignVertical,
    this.labelText,
    this.textDirection,
    this.readOnly = false,
    this.cursorHeight,
    this.onTap,
    this.errorBorder,
    this.autoFocus = false,
  });
  final String? hintText;
  final Widget? prefixWidget;
  final Widget? suffixWidget;
  final TextEditingController? controller;
  final TextStyle? hintStyle;
  final TextInputAction? textInputAction;
  final Function(String)? onFieldSubmitted;
  final FocusNode? focusNode;
  final TextInputType? textInputType;
  final bool obscure;
  final bool widePrefix;
  final String? Function(String?)? validator;
  final AutovalidateMode? autovalidateMode;
  final void Function(String)? onChanged;
  final int maxLines;
  final List<TextInputFormatter>? inputFormatters;
  final Color? fillColor;
  final TextAlign? textAlign;
  final InputBorder? inputBorder;
  final InputBorder? errorBorder;
  final EdgeInsetsGeometry? contentPadding;
  final TextStyle? textStyle;
  final TextAlignVertical? textAlignVertical;
  final String? labelText;
  final TextDirection? textDirection;
  final bool readOnly;
  final double? cursorHeight;
  final GestureTapCallback? onTap;
  final bool autoFocus;

  @override
  State<MainTextField> createState() => _MainTextFieldState();
}

class _MainTextFieldState extends State<MainTextField> {
  bool fieldFocused = false;
  bool obscuring = false;

  @override
  void initState() {
    obscuring = widget.obscure;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: 55.h),
      child: Focus(
        onFocusChange: (value) {
          fieldFocused = value;
          setState(() {});
        },
        child: GestureDetector(
          onTap: widget.onTap,
          child: AbsorbPointer(
            absorbing: widget.onTap != null,
            child: TextFormField(
                autofocus: widget.autoFocus,
                readOnly: widget.readOnly,
                textDirection: widget.textDirection,
                autocorrect: false,
                validator: widget.validator,
                autovalidateMode: widget.autovalidateMode,
                
                obscureText: obscuring,
                cursorColor: Colors.black,
                cursorErrorColor: AppColors.hiaErrorBorderColor,
                scrollPadding: EdgeInsets.only(bottom: 30.h),
                decoration: InputDecoration(
                  alignLabelWithHint: true,
                  labelText: widget.labelText,
                  labelStyle: widget.labelText != null
                      ? AppTextStyles(context).px14wBold().copyWith(
                          fontSize: fieldFocused ? 14.sp : 12.sp,
                          fontWeight:
                              fieldFocused ? FontWeight.w700 : FontWeight.w400,
                          color: !fieldFocused
                              ? AppColors.primaryGreyA7Color
                              : AppColors.textB9BlueColor)
                      : null,
                  enabledBorder: widget.inputBorder ?? textFieldEnabledBorder,
                  disabledBorder: widget.inputBorder ?? textFieldEnabledBorder,
                  focusedBorder: widget.inputBorder ?? textFieldFocusedBorder,
                  focusedErrorBorder:
                      widget.errorBorder ?? textFieldErrorBorder,
                  border: widget.inputBorder ?? textFieldEnabledBorder,
                  errorBorder: widget.errorBorder ?? textFieldErrorBorder,
                  errorStyle: AppTextStyles(context)
                      .px10wRegularWithFont(EnglishFontFamily.sfpro)
                      .copyWith(color: AppColors.hiaErrorBorderColor),
                  filled: true,
                  hintStyle: widget.hintStyle ??
                      AppTextStyles(context)
                          .px14wRegularWithFont(EnglishFontFamily.sfpro)
                          .copyWith(
                            color: AppColors.hiatextBodyColor,
                          ),
                  hintText: widget.hintText,
                  contentPadding: widget.contentPadding ??
                      EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                  fillColor: widget.fillColor ?? Colors.white,
                  focusColor: widget.fillColor ?? Colors.white,
                  prefixIcon: widget.widePrefix
                      ? widget.prefixWidget
                      : widget.prefixWidget != null
                          ? IconButton(
                              icon: widget.prefixWidget!, onPressed: () {})
                          : null,
                  suffixIcon: widget.obscure
                      ? GestureDetector(
                          onTap: () => setState(() => obscuring = !obscuring),
                          child: Icon(
                            obscuring ? Icons.visibility_off : Icons.visibility,
                            color: AppColors.primaryGreyA7Color,
                            size: 23.sp,
                          ),
                        )
                      : widget.suffixWidget,
                ),
                textAlignVertical: widget.textAlignVertical,
                textAlign: widget.textAlign ?? TextAlign.start,
                controller: widget.controller,
                onChanged: widget.onChanged,
                textInputAction: widget.textInputAction,
                cursorHeight: widget.cursorHeight ?? 18.h,
                cursorWidth: 1.0.w,
                style: widget.textStyle ??
                    AppTextStyles(context)
                        .px14wRegularWithFont(EnglishFontFamily.sfpro)
                        .copyWith(
                          color: AppColors.hiatextBodyColor,
                        ),
                focusNode: widget.focusNode,
                onFieldSubmitted: widget.onFieldSubmitted,
                keyboardType: widget.textInputType,
                maxLines: widget.maxLines,
                inputFormatters: widget.inputFormatters),
          ),
        ),
      ),
    );
  }
}
