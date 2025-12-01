import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class InputChispa extends StatelessWidget {
  final TextEditingController controller;
  final String placeholder;
  final bool autofocus;
  final ValueChanged<String>? onSubmitted;

  const InputChispa({
    super.key,
    required this.controller,
    this.placeholder = '¿Qué quieres hacer?',
    this.autofocus = false,
    this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      autofocus: autofocus,
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: placeholder,
        hintStyle: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w400,
          color: AppColors.placeholder,
        ),
        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.border,
            width: 2,
          ),
        ),
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.border,
            width: 2,
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: AppColors.accent,
            width: 2,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          vertical: AppSpacing.md,
        ),
      ),
      onSubmitted: onSubmitted,
    );
  }
}