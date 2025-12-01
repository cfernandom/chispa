import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/input_chispa.dart';
import '../services/chispa_service.dart';

class CapturarScreen extends StatefulWidget {
  const CapturarScreen({super.key});

  @override
  State<CapturarScreen> createState() => _CapturarScreenState();
}

class _CapturarScreenState extends State<CapturarScreen> {
  final _controller = TextEditingController();
  final _chispaService = ChispaService();
  bool _guardando = false;

  Future<void> _guardar() async {
    final texto = _controller.text.trim();
    if (texto.isEmpty) return;

    setState(() => _guardando = true);

    try {
      await _chispaService.crear(texto);
      _controller.clear();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Chispa guardada'),
            backgroundColor: AppColors.textPrimary,
            behavior: SnackBarBehavior.floating,
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } finally {
      setState(() => _guardando = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            children: [
              const SizedBox(height: AppSpacing.xxl),
              
              Text(
                '¿Qué quieres hacer?',
                style: Theme.of(context).textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              InputChispa(
                controller: _controller,
                autofocus: true,
                onSubmitted: (_) => _guardar(),
              ),
              
              const SizedBox(height: AppSpacing.xl),
              
              ElevatedButton(
                onPressed: _guardando ? null : _guardar,
                child: _guardando
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Guardar'),
              ),
              
              const Spacer(),
              
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/lista');
                },
                child: Text(
                  'Ver chispas pendientes',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              const SizedBox(height: AppSpacing.xl),
            ],
          ),
        ),
      ),
    );
  }
}