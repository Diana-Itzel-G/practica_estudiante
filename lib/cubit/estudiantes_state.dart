import 'package:equatable/equatable.dart';
import '../models/estudiante.dart';

sealed class EstudiantesState extends Equatable {
  const EstudiantesState();

  @override
  List<Object?> get props => [];
}

// Estado inicial
class EstudiantesInicial extends EstudiantesState {
  const EstudiantesInicial();
}

// Estado de carga
class EstudiantesCarga extends EstudiantesState {
  const EstudiantesCarga();
}

// Estado vacío
class EstudiantesVacio extends EstudiantesState {
  const EstudiantesVacio();
}

// Estado de éxito
class EstudiantesExito extends EstudiantesState {
  final List<Estudiante> estudiantes;

  const EstudiantesExito(this.estudiantes);

  @override
  List<Object?> get props => [estudiantes];
}

// Estado de error
class EstudiantesError extends EstudiantesState {
  final String mensaje;

  const EstudiantesError(this.mensaje);

  @override
  List<Object?> get props => [mensaje];
}