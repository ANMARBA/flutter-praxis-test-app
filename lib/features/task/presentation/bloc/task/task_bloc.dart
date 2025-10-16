import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_notes/features/task/domain/entities/task_entity.dart';
import 'package:flutter_notes/features/task/domain/enums/task_status_enum.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_event.dart';
import 'package:flutter_notes/features/task/presentation/bloc/task/task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final List<TaskEntity> tasks = [];

  TaskBloc() : super(InitialState()) {
    on<AddTaskEvent>(_addTaskEvent);
    on<CompletedTaskEvent>(_completedTaskEvent);
    on<DeletedTaskEvent>(_deletedTaskEvent);
  }

  _addTaskEvent(AddTaskEvent event, Emitter<TaskState> emit) {
    emit(LoadingState());

    tasks.add(event.task);

    emit(LoadedTaskState(tasks));
  }

  _completedTaskEvent(CompletedTaskEvent event, Emitter<TaskState> emit) {
    emit(LoadingState());

    final updatedList = tasks.map((task) {
      if (task.uuid == event.uuid) {
        return task.copyWith(status: TaskStatusEnum.completed);
      }
      return task;
    }).toList();

    tasks
      ..clear()
      ..addAll(updatedList);

    emit(LoadedTaskState(List.from(tasks)));
  }

  _deletedTaskEvent(DeletedTaskEvent event, Emitter<TaskState> emit) {
    emit(LoadingState());

    tasks.removeWhere((item) => item.uuid == event.uuid);

    emit(LoadedTaskState(tasks));
  }
}
