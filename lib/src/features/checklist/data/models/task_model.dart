import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';

class TaskModel {
  final Task task;

  const TaskModel(this.task);

  factory TaskModel.fromMap({
    required String id,
    required Map<String, dynamic> map,
  }) {
    return TaskModel(
      Task(
        id: id,
        groupId: map['groupId'] as String,
        title: map['title'] as String,
        doneBy: {...(map['doneBy'] as List? ?? const []).cast<String>()},
      ),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'groupId': task.groupId,
      'title': task.title,
      'doneBy': task.doneBy.toList(),
    };
  }
}
