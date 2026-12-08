import 'package:cloud_firestore/cloud_firestore.dart';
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
        createdAt: (map['createdAt'] as Timestamp?)?.toDate(),
        updatedAt: (map['updatedAt'] as Timestamp?)?.toDate(),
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
