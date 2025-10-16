import 'package:flutter_notes/features/task/domain/entities/task_entity.dart';

abstract class TaskState {}

class InitialState extends TaskState {}

class LoadingState extends TaskState {}

class LoadedTaskState extends TaskState {
  final List<TaskEntity> tasks;

  LoadedTaskState(this.tasks);
}
