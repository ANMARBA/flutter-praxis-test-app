import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_notes/features/task/domain/entities/task_entity.dart';
import 'package:flutter_notes/features/task/domain/enums/task_status_enum.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_bloc.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_event.dart';

class TaskCard extends StatelessWidget {
  final TaskEntity task;

  const TaskCard({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (task.status == TaskStatusEnum.pending)
              Align(
                alignment: Alignment.centerRight,
                child: Checkbox(
                  value: false,
                  onChanged: (_) {
                    context.read<TaskBloc>().add(CompletedTaskEvent(task.uuid));
                  },
                ),
              ),
            const Text(
              'Descripción',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(task.description),
            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton.icon(
                onPressed: () {
                  _showMyDialog(context);
                },
                label: const Text('Eliminar tarea'),
                icon: const Icon(Icons.delete_outline),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showMyDialog(BuildContext context) async {
    return showDialog<void>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text('¿Esta seguro que desea eliminar esta tarea?'),
          actions: <Widget>[
            TextButton(
              child: const Text('No'),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
            TextButton(
              child: const Text('Eliminar'),
              onPressed: () {
                context.read<TaskBloc>().add(DeletedTaskEvent(task.uuid));
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                  content: Text("Tarea eliminada exitosamente"),
                ));
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }
}
