import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/estudiantes_cubit.dart';
import '../cubit/estudiantes_state.dart';

class EstudiantesPage extends StatelessWidget {
  const EstudiantesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<EstudiantesCubit, EstudiantesState>(
  builder: (context, state) {
    if (state is EstudiantesExito) {
      return Text(
        'Consulta de estudiantes (${state.estudiantes.length})',
      );
    }

    return const Text('Consulta de estudiantes');
  },
),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Reiniciar',
            onPressed: () {
              context.read<EstudiantesCubit>().reiniciar();
            },
          ),
        ],
      ),

      body: BlocBuilder<EstudiantesCubit, EstudiantesState>(
        builder: (context, state) {

          if (state is EstudiantesInicial) {
            return const Center(
              child: Text(
                'Presiona el botón para comenzar',
              ),
            );
          }

          if (state is EstudiantesCarga) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is EstudiantesVacio) {
            return const Center(
              child: Text(
                'No hay estudiantes registrados',
              ),
            );
          }

          if (state is EstudiantesError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Colors.red,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    state.mensaje,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context
                          .read<EstudiantesCubit>()
                          .cargarEstudiantes();
                    },
                    child: const Text('Reintentar'),
                  ),
                ],
              ),
            );
          }

          if (state is EstudiantesExito) {
            return ListView.builder(
              itemCount: state.estudiantes.length,
              itemBuilder: (context, index) {
                final estudiante = state.estudiantes[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Text('${estudiante.id}'),
                    ),
                    title: Text(estudiante.nombre),
                    subtitle: Text(
                      '${estudiante.correo}\n${estudiante.ciudad}',
                    ),
                    isThreeLine: true,
                  ),
                );
              },
            );
          }

          return const SizedBox();
        },
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          context
              .read<EstudiantesCubit>()
              .cargarEstudiantes();
        },
        icon: const Icon(Icons.download),
        label: const Text('Cargar estudiantes'),
      ),
    );
  }
}