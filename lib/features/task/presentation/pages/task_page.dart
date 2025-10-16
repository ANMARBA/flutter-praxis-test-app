import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_notes/features/task/presentation/bloc/task/task_bloc.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_state.dart';
import 'package:flutter_notes/features/task/presentation/pages/add_page.dart';
import 'package:flutter_notes/features/task/presentation/widgets/task_card.dart';

class TaskPage extends StatefulWidget {
  const TaskPage({super.key});

  @override
  State<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TaskBloc(),
      child: const _TaskListView(),
    );
  }
}

class _TaskListView extends StatelessWidget {
  const _TaskListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TaskBloc, TaskState>(
          builder: (context, state) {
            if (state is LoadingState) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is LoadedTaskState) {
              final tasks = state.tasks;
              if (tasks.isEmpty) return const _EmptyTaskView();

              return ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                itemCount: tasks.length,
                itemBuilder: (context, i) {
                  final task = tasks[i];
                  return TaskCard(key: ValueKey(task.uuid), task: task);
                },
              );
            }

            return const _EmptyTaskView();
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(context, AddPage.route(context.read<TaskBloc>()));
        },
        label: const Text('Agregar tarea'),
        icon: const Icon(Icons.add),
      ),
    );
  }
}

class _EmptyTaskView extends StatelessWidget {
  const _EmptyTaskView();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text('No tienes tareas actualmente'),
    );
  }
}
