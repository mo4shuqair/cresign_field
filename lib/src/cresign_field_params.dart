import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'cresign_field_controller.dart';
import 'typedef.dart';

class CresignFieldParams extends Equatable {
  @override
  List<Object?> get props => [
    height,
    label,
    suffixIcon,
    obscureText,
    enabled,
    validator,
    textInputAction,
    padding,
    radius,
    inputFormatters,
    centerInput,
    onEditingComplete,
    keyboardType,
    hintStyle,
    filled,
    onChanged,
    onTap,
    validationListener,
    maintainErrorSize,
    readOnly,
    maxLines,
    inputBorder,
  ];

  const CresignFieldParams({
    this.height,
    required this.controller,
    required this.label,
    this.suffixIcon,
    this.obscureText = false,
    this.enabled = true,
    this.validator,
    this.textInputAction = TextInputAction.next,
    this.padding,
    this.radius = 32,
    this.inputFormatters,
    this.focusNode,
    this.centerInput = false,
    this.onEditingComplete,
    this.keyboardType,
    this.hintStyle,
    this.filled = true,
    this.onChanged,
    this.onTap,
    this.validationListener,
    this.maintainErrorSize = true,
    this.readOnly,
    this.maxLines = 1,
    this.appFieldController,
    this.inputBorder,
  });

  final double? height;
  final TextEditingController controller;
  final String label;
  final Widget? suffixIcon;
  final bool obscureText;
  final bool enabled;
  final String? Function(String?)? validator;
  final TextInputAction? textInputAction;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final List<TextInputFormatter>? inputFormatters;
  final FocusNode? focusNode;
  final bool centerInput;
  final VoidCallback? onEditingComplete;
  final TextInputType? keyboardType;
  final TextStyle? hintStyle;
  final bool filled;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final ValidationListener? validationListener;
  final bool maintainErrorSize;
  final bool? readOnly;
  final int maxLines;
  final CresignFieldController? appFieldController;
  final InputBorder? inputBorder;

  CresignFieldParams copyWith({
    CresignFieldController? appFieldController,
    double? height,
    TextEditingController? controller,
    String? label,
    Widget? suffixIcon,
    bool? obscureText,
    bool? enabled,
    String? Function(String?)? validator,
    TextInputAction? textInputAction,
    EdgeInsetsGeometry? padding,
    double? radius,
    List<TextInputFormatter>? inputFormatters,
    FocusNode? focusNode,
    bool? centerInput,
    VoidCallback? onEditingComplete,
    TextInputType? keyboardType,
    TextStyle? hintStyle,
    bool? filled,
    ValueChanged<String>? onChanged,
    VoidCallback? onTap,
    ValidationListener? validationListener,
    bool? maintainErrorSize,
    bool? readOnly,
    int? maxLines,
    InputBorder? inputBorder,
  }) {
    return CresignFieldParams(
      appFieldController: appFieldController ?? this.appFieldController,
      height: height ?? this.height,
      controller: controller ?? this.controller,
      label: label ?? this.label,
      suffixIcon: suffixIcon ?? this.suffixIcon,
      obscureText: obscureText ?? this.obscureText,
      enabled: enabled ?? this.enabled,
      validator: validator ?? this.validator,
      textInputAction: textInputAction ?? this.textInputAction,
      padding: padding ?? this.padding,
      radius: radius ?? this.radius,
      inputFormatters: inputFormatters ?? this.inputFormatters,
      focusNode: focusNode ?? this.focusNode,
      centerInput: centerInput ?? this.centerInput,
      onEditingComplete: onEditingComplete ?? this.onEditingComplete,
      keyboardType: keyboardType ?? this.keyboardType,
      hintStyle: hintStyle ?? this.hintStyle,
      filled: filled ?? this.filled,
      onChanged: onChanged ?? this.onChanged,
      onTap: onTap ?? this.onTap,
      validationListener: validationListener ?? this.validationListener,
      maintainErrorSize: maintainErrorSize ?? this.maintainErrorSize,
      readOnly: readOnly ?? this.readOnly,
      maxLines: maxLines ?? this.maxLines,
      inputBorder: inputBorder ?? this.inputBorder,
    );
  }
}
