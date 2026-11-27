import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/estudiante_service.dart';
import 'estudiantes_state.dart';

class EstudiantesCubit extends Cubit<EstudiantesState> {
  final EstudianteService _servicio;

  EstudiantesCubit(this._servicio)
      : super(const EstudiantesInicial());

  Future<void> cargarEstudiantes() async {
    emit(const EstudiantesCarga());

    try {
      final datos = await _servicio.obtenerEstudiantes();

      if (datos.isEmpty) {
        emit(const EstudiantesVacio());
      } else {
        emit(EstudiantesExito(datos));
      }
    } catch (e) {
      emit(
        const EstudiantesError(
          'No se pudieron cargar los datos. Revisa tu conexión a internet.',
        ),
      );
    }
  }

  void reiniciar() {
    emit(const EstudiantesInicial());
  }

  void ordenarPorNombre() {
    if (state is EstudiantesExito) {
      final actual = state as EstudiantesExito;

      final listaOrdenada = [...actual.estudiantes];

      listaOrdenada.sort(
        (a, b) => a.nombre.compareTo(b.nombre),
      );

      emit(
        EstudiantesExito(listaOrdenada),
      );
    }
  }
}