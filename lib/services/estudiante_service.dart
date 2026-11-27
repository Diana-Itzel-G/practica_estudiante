import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/estudiante.dart';

class EstudianteService {

  final bool simularVacio;

  const EstudianteService({
    this.simularVacio = false,
  });

  Future<List<Estudiante>> obtenerEstudiantes() async {
    if (simularVacio) {
      await Future.delayed(
  const Duration(seconds: 3),
);
      return [];
    }

    final respuesta = await http
        .get(
          Uri.parse(
            'https://jsonplaceholder.typicode.com/users',
          ),
        )
        .timeout(const Duration(seconds: 10));

    if (respuesta.statusCode != 200) {
      throw Exception('Error del servidor');
    }

    final List<dynamic> datos =
        jsonDecode(respuesta.body);

    return datos
        .map(
          (json) => Estudiante.fromJson(
            json as Map<String, dynamic>,
          ),
        )
        .toList();
  }
}