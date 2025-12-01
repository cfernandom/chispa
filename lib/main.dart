import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'features/chispa/screens/capturar_screen.dart';
import 'features/chispa/screens/lista_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ChispaApp());
}

class ChispaApp extends StatelessWidget {
  const ChispaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chispa',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/capturar',
      routes: {
        '/capturar': (context) => const CapturarScreen(),
        '/lista': (context) => const ListaScreen(),
      },
    );
  }
}