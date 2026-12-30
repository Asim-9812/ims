import 'package:flutter/material.dart';

import '../managers/color_manager.dart';
import '../managers/radius_manager.dart';
import '../managers/spacing_manager.dart';
import '../managers/typography_manager.dart';

class AppTextField extends StatelessWidget {
  final String? label;
  final String? hint;
  final String? errorText;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final int maxLines;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.errorText,
    this.controller,
    this.onChanged,
    this.validator,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.readOnly = false,
    this.prefixIcon,
    this.suffixIcon,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: TypographyManager.getLabelLarge(color: ColorManager.black),
          ),
          const SizedBox(height: SpacingManager.xs),
        ],
        TextFormField(
          controller: controller,
          onChanged: onChanged,
          validator: validator,
          keyboardType: keyboardType,
          obscureText: obscureText,
          readOnly: readOnly,
          maxLines: maxLines,
          style: TypographyManager.getInputText(),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TypographyManager.getBodyMedium(
              color: ColorManager.grey,
            ),
            errorText: errorText,
            prefixIcon: prefixIcon,
            suffixIcon: suffixIcon,
            filled: false,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: SpacingManager.lg,
              vertical: SpacingManager.md,
            ),
            border: const OutlineInputBorder(
              borderRadius: RadiusManager.borderMedium,
              borderSide: BorderSide(color: ColorManager.darkGrey),
            ),
            enabledBorder: const OutlineInputBorder(
              borderRadius: RadiusManager.borderMedium,
              borderSide: BorderSide(color: ColorManager.darkGrey),
            ),
            focusedBorder: const OutlineInputBorder(
              borderRadius: RadiusManager.borderMedium,
              borderSide: BorderSide(color: ColorManager.primary, width: 1.5),
            ),
            errorBorder: const OutlineInputBorder(
              borderRadius: RadiusManager.borderMedium,
              borderSide: BorderSide(color: ColorManager.error),
            ),
            focusedErrorBorder: const OutlineInputBorder(
              borderRadius: RadiusManager.borderMedium,
              borderSide: BorderSide(color: ColorManager.error, width: 1.5),
            ),
          ),
        ),
      ],
    );
  }
}
