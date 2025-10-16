import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

import 'package:flutter_notes/features/task/domain/entities/task_entity.dart';
import 'package:flutter_notes/features/task/domain/enums/task_status_enum.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_bloc.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_event.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_state.dart';

class AddPage extends StatefulWidget {
  const AddPage({super.key});

  static Route route(TaskBloc bloc) {
    return MaterialPageRoute(
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const AddPage(),
      ),
    );
  }

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskBloc, TaskState>(
      listener: (context, state) {
        if (state is LoadedTaskState) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tarea guardada exitosamente')),
          );
          Navigator.pop(context, true);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Nueva tarea')),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Form(
              child: Column(
                children: [
                  TextFormField(
                    controller: controller,
                    decoration: const InputDecoration(
                      labelText: 'Descripción',
                      border: OutlineInputBorder(),
                    ),
                    minLines: 2,
                    maxLines: 4,
                  )
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () {
            if (controller.text.trim().isEmpty) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                    content: Text('Por favor, ingresa una descripción')),
              );
              return;
            }

            var uuid = const Uuid();

            final task = TaskEntity(
              uuid: uuid.v1(),
              description: controller.text.trim(),
              status: TaskStatusEnum.pending,
            );

            context.read<TaskBloc>().add(AddTaskEvent(task));
          },
          label: const Text('Guardar'),
          icon: const Icon(Icons.save),
        ),
      ),
    );
  }
}
