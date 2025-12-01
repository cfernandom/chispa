import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../../features/chispa/models/chispa_completa.dart';
import 'chip_categoria.dart';

class CardChispa extends StatelessWidget {
  final ChispaCompleta chispaCompleta;
  final VoidCallback? onTap;
  final VoidCallback? onCompletar;
  final VoidCallback? onDescartar;

  const CardChispa({
    super.key,
    required this.chispaCompleta,
    this.onTap,
    this.onCompletar,
    this.onDescartar,
  });

  @override
  Widget build(BuildContext context) {
    final esPendiente = chispaCompleta.estadoActual.nombre == 'pendiente';
    final esCompletada = chispaCompleta.estadoActual.nombre == 'completada';

    return Dismissible(
      key: Key('chispa_${chispaCompleta.chispa.id}'),
      direction: esPendiente
          ? DismissDirection.horizontal
          : DismissDirection.none,
      confirmDismiss: (direction) async {
        if (direction == DismissDirection.startToEnd) {
          onCompletar?.call();
        } else if (direction == DismissDirection.endToStart) {
          onDescartar?.call();
        }
        return false; // No eliminamos visualmente, el servicio actualiza
      },
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.successLight,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Icon(
          Icons.check,
          color: AppColors.success,
        ),
      ),
      secondaryBackground: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.neutralLight,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Icon(
          Icons.close,
          color: AppColors.neutral,
        ),
      ),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppRadius.md),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _buildIndicador(esPendiente, esCompletada),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      chispaCompleta.chispa.texto,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            decoration: esCompletada
                                ? TextDecoration.lineThrough
                                : null,
                            color: esCompletada
                                ? AppColors.textSecondary
                                : AppColors.textPrimary,
                          ),
                    ),
                  ),
                ],
              ),
              if (chispaCompleta.categorias.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Padding(
                  padding: const EdgeInsets.only(left: 36),
                  child: Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.xs,
                    children: chispaCompleta.categorias
                        .map((c) => ChipCategoria(nombre: c.nombre))
                        .toList(),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIndicador(bool esPendiente, bool esCompletada) {
    if (esCompletada) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.success,
        ),
        child: Icon(
          Icons.check,
          size: 16,
          color: AppColors.surface,
        ),
      );
    }

    if (esPendiente) {
      return Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: AppColors.placeholder,
            width: 2,
          ),
        ),
      );
    }

    // Descartada
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.neutral,
      ),
      child: Icon(
        Icons.close,
        size: 16,
        color: AppColors.surface,
      ),
    );
  }
}