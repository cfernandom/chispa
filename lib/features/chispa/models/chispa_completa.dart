import '../../estado/models/estado.dart';
import '../../categoria/models/categoria.dart';
import 'chispa.dart';

class ChispaCompleta {
  final Chispa chispa;
  final Estado estadoActual;
  final List<Categoria> categorias;

  ChispaCompleta({
    required this.chispa,
    required this.estadoActual,
    required this.categorias,
  });
}