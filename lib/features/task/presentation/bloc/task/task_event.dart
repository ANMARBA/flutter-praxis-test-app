import 'package:flutter_notes/features/task/domain/entities/task_entity.dart';

abstract class TaskEvent {}

class AddTaskEvent extends TaskEvent {
  final TaskEntity task;

  AddTaskEvent(this.task);
}

class DeletedTaskEvent extends TaskEvent {
  final String uuid;

  DeletedTaskEvent(this.uuid);
}

class CompletedTaskEvent extends TaskEvent {
  final String uuid;

  CompletedTaskEvent(this.uuid);
}
