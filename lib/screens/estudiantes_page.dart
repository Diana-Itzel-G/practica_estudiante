import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/estudiantes_cubit.dart';
import '../cubit/estudiantes_state.dart';

import '../theme/app_theme.dart';

class EstudiantesPage extends StatelessWidget {
  const EstudiantesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: BlocBuilder<EstudiantesCubit, EstudiantesState>(
          builder: (context, state) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Estudiantes'),
                if (state is EstudiantesExito) ...[
                  const SizedBox(width: 10),
                  _Contador(total: state.estudiantes.length),
                ],
              ],
            );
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
          const SizedBox(width: 4),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1),
        ),
      ),
      body: BlocBuilder<EstudiantesCubit, EstudiantesState>(
        builder: (context, state) {
          if (state is EstudiantesInicial) {
            return const Center(child: Text('Presiona el botón para comenzar'));
          }

          if (state is EstudiantesCarga) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is EstudiantesVacio) {
            return const Center(child: Text('No hay estudiantes registrados'));
          }

          if (state is EstudiantesError) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 8),
                  Text(state.mensaje, textAlign: TextAlign.center),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    onPressed: () {
                      context.read<EstudiantesCubit>().cargarEstudiantes();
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
                    leading: CircleAvatar(child: Text('${estudiante.id}')),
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
          context.read<EstudiantesCubit>().cargarEstudiantes();
        },
        icon: const Icon(Icons.download),
        label: const Text('Cargar estudiantes'),
      ),
    );
  }
}

/// Número de estudiantes en una etiqueta de color suave.
class _Contador extends StatelessWidget {
  const _Contador({required this.total});
  final int total;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 2),
      decoration: BoxDecoration(
        color: AppColores.primario.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        '$total',
        style: const TextStyle(
          color: AppColores.primario,
          fontSize: 13,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
