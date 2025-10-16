import 'package:flutter_notes/features/task/domain/enums/task_status_enum.dart';

class TaskEntity {
  final String uuid;
  final TaskStatusEnum status;
  final String description;

  const TaskEntity({
    required this.uuid,
    required this.status,
    required this.description,
  });

  TaskEntity copyWith({
    TaskStatusEnum? status,
  }) {
    return TaskEntity(
      uuid: uuid,
      status: status ?? this.status,
      description: description,
    );
  }
}
