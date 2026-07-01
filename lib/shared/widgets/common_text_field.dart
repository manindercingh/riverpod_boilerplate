import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:boilerplate_riverpod/app/constants/app_constants.dart';
import 'package:boilerplate_riverpod/app/constants/assets.dart';
import 'package:boilerplate_riverpod/shared/helpers/helper.dart';
import 'package:boilerplate_riverpod/shared/widgets/common_image_widget.dart';

class CommonTextField extends StatefulWidget {
  final TextEditingController? controller;
  final bool? obscureText, isEnabled;
  final TextInputType? keyboardType;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? hintText;
  final String? prefixText;
  final int? maxLines;
  final int? minLines;

  final double horizontalPadding, verticalPadding;
  final int? maxLength;
  final Color? borderColor, bgColor, textColor;
  final Color? hintTextColor;
  final Color? suffixColor;
  final Color? suffixFocusedColor;
  final TextCapitalization? textCapitalization;
  final double? borderRadius;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final bool enablePasswordToggle, readOnly;

  const CommonTextField({
    super.key,
    this.controller,
    this.obscureText,
    this.textColor,
    this.textCapitalization,
    this.enablePasswordToggle = false,
    this.readOnly = false,
    this.focusNode,
    this.horizontalPadding = 0,
    this.verticalPadding = 2,
    this.onChanged,
    this.isEnabled,
    this.bgColor = AppColors.white,
    this.borderColor = AppColors.primaryLight,
    this.inputFormatters,
    this.borderRadius,
    this.keyboardType,
    this.maxLength,
    this.prefixIcon,
    this.hintTextColor,
    this.suffixIcon,
    this.prefixText,
    this.hintText,
    this.minLines,
    this.maxLines = 1,
    this.suffixColor = AppColors.lightBlackColor,
    this.suffixFocusedColor = AppColors.black,
    this.textInputAction,
  });

  // suffixFocusedColor: AppColor.primary,
  // suffixColor: AppColor.textFieldHintTextColor,

  @override
  State<CommonTextField> createState() => _CommonTextFieldState();
}

class _CommonTextFieldState extends State<CommonTextField> {
  late FocusNode _focusNode;
  late bool _obscure;

  @override
  void initState() {
    super.initState();
    _obscure = widget.obscureText ?? false;
    _focusNode = FocusNode()
      ..addListener(() {
        setState(() {});
      });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isFocused = (widget.focusNode ?? _focusNode).hasFocus;

    final borderProperties = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 10),
      borderSide: BorderSide(color: widget.borderColor ?? AppColors.white),
    );

    Color? suffixIconColor = isFocused
        ? widget.suffixFocusedColor
        : widget.suffixColor;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.horizontalPadding,
        vertical: widget.verticalPadding,
      ),
      child: TextField(
        focusNode: widget.focusNode ?? _focusNode,
        maxLines: widget.maxLines,
        minLines: widget.minLines,
        style: context.appTextTheme.displayMedium?.copyWith(
          fontWeight: FontWeight.w600,
          fontSize: 16,
          color: (widget.isEnabled ?? true) ? null : AppColors.greyText,
        ),
        cursorColor: AppColors.primary,
        obscureText: widget.enablePasswordToggle
            ? _obscure
            : widget.obscureText ?? false,
        controller: widget.controller,
        textInputAction: widget.textInputAction,
        inputFormatters: widget.inputFormatters,
        textCapitalization:
            widget.textCapitalization ?? TextCapitalization.none,
        keyboardType: widget.keyboardType,
        onChanged: widget.onChanged,
        readOnly: widget.readOnly,
        maxLength: widget.maxLength,
        decoration: InputDecoration(
          counterText: "",
          disabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: widget.borderColor ?? AppColors.white,
            ),
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 14),
          ),
          enabled: widget.isEnabled ?? true,
          filled: true,
          fillColor: widget.bgColor ?? AppColors.white,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.enablePasswordToggle
              ? InkWell(
                  onTap: () {
                    setState(() {
                      _obscure = !_obscure;
                    });
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(left: 13.0, right: 15),
                    child: IconTheme(
                      data: IconThemeData(color: suffixIconColor),
                      child: CommonImageWidget(
                        img: _obscure ? Assets.icEyeHide : Assets.icEyeShow,
                        width: 6.spMin,
                        transitionDurationMillis: 0,
                        height: 6.spMin,
                      ),
                    ),
                  ),
                )
              // IconButton(
              //         icon: Icon(
              //           _obscure
              //               ? Icons.visibility_off_rounded
              //               : Icons.visibility_rounded,
              //         ),
              //         onPressed: () {
              //           setState(() {
              //             _obscure = !_obscure;
              //           });
              //         },
              //       )
              : widget.suffixIcon != null
              ? Padding(
                  padding: const EdgeInsets.only(left: 13.0, right: 10),
                  child: IconTheme(
                    data: IconThemeData(color: suffixIconColor),
                    child: widget.suffixIcon ?? SizedBox(),
                  ),
                )
              : null,
          prefixText: widget.prefixText,
          prefixStyle: context.appTextTheme.bodyMedium?.copyWith(
            color: AppColors.black,
          ),
          hintText: widget.hintText ?? "",
          hintStyle: context.appTextTheme.bodyMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: AppConstants.fontFamily,
            color: widget.hintTextColor ?? AppColors.textFieldHintTextColor,
          ),
          errorBorder: borderProperties,
          enabledBorder: borderProperties,
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius ?? 16),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
          border: borderProperties,
        ),
      ),
    );
  }
}
