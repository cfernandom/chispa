import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FiltroEstado extends StatelessWidget {
  final String nombre;
  final bool activo;
  final VoidCallback onTap;

  const FiltroEstado({
    super.key,
    required this.nombre,
    required this.activo,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: activo ? AppColors.textPrimary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppRadius.full),
          border: activo
              ? null
              : Border.all(
                  color: AppColors.border,
                  width: 1,
                ),
        ),
        child: Text(
          nombre,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: activo ? AppColors.surface : AppColors.textSecondary,
          ),
        ),
      ),
    );
  }
}