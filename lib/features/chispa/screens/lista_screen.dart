import 'package:flutter/material.dart';
import '../../../core/theme/app_theme.dart';
import '../models/chispa_completa.dart';
import '../services/chispa_service.dart';

class ListaScreen extends StatefulWidget {
  const ListaScreen({super.key});

  @override
  State<ListaScreen> createState() => _ListaScreenState();
}

class _ListaScreenState extends State<ListaScreen> {
  final _chispaService = ChispaService();
  List<ChispaCompleta> _chispas = [];
  bool _cargando = true;

  @override
  void initState() {
    super.initState();
    _cargarChispas();
  }

  Future<void> _cargarChispas() async {
    setState(() => _cargando = true);
    
    try {
      final chispas = await _chispaService.obtenerPendientes();
      setState(() => _chispas = chispas);
    } finally {
      setState(() => _cargando = false);
    }
  }

  Future<void> _completar(ChispaCompleta chispa) async {
    await _chispaService.completar(chispa.chispa.id!);
    _cargarChispas();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pendientes'),
        backgroundColor: AppColors.surface,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
      ),
      body: _cargando
          ? const Center(child: CircularProgressIndicator())
          : _chispas.isEmpty
              ? _buildVacio()
              : _buildLista(),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/capturar');
          _cargarChispas();
        },
        backgroundColor: AppColors.textPrimary,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildVacio() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lightbulb_outline,
            size: 64,
            color: AppColors.placeholder,
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            'No tienes chispas pendientes',
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/capturar'),
            child: const Text('Capturar una chispa'),
          ),
        ],
      ),
    );
  }

  Widget _buildLista() {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: _chispas.length,
      itemBuilder: (context, index) {
        final chispa = _chispas[index];
        return _buildCard(chispa);
      },
    );
  }

  Widget _buildCard(ChispaCompleta chispa) {
    return Dismissible(
      key: Key('chispa_${chispa.chispa.id}'),
      direction: DismissDirection.startToEnd,
      onDismissed: (_) => _completar(chispa),
      background: Container(
        alignment: Alignment.centerLeft,
        padding: const EdgeInsets.only(left: AppSpacing.lg),
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.successLight,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Icon(Icons.check, color: AppColors.success),
      ),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.md),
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
        child: Row(
          children: [
            GestureDetector(
              onTap: () => _completar(chispa),
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.placeholder,
                    width: 2,
                  ),
                ),
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                chispa.chispa.texto,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ],
        ),
      ),
    );
  }
}