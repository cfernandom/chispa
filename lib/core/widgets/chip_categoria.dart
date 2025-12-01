import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class ChipCategoria extends StatelessWidget {
  final String nombre;
  final bool esBotonAnadir;
  final VoidCallback? onTap;
  final VoidCallback? onEliminar;

  const ChipCategoria({
    super.key,
    required this.nombre,
    this.esBotonAnadir = false,
    this.onTap,
    this.onEliminar,
  });

  @override
  Widget build(BuildContext context) {
    if (esBotonAnadir) {
      return GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.md,
            vertical: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: AppColors.placeholder,
              style: BorderStyle.solid,
              width: 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.add,
                size: 16,
                color: AppColors.textSecondary,
              ),
              const SizedBox(width: AppSpacing.xs),
              Text(
                'añadir',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: AppColors.chipBackground,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              nombre,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.accent,
              ),
            ),
            if (onEliminar != null) ...[
              const SizedBox(width: AppSpacing.xs),
              GestureDetector(
                onTap: onEliminar,
                child: Icon(
                  Icons.close,
                  size: 14,
                  color: AppColors.accent,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}