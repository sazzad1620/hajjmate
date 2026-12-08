import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';

class Task extends Equatable {
  final String id;
  final String groupId;
  final String title;
  final Set<String> _doneBy;

  // Both are set by the storage; [updatedAt] only after the title changed.
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Throws [ArgumentError] when the title is blank.
  Task({
    required this.id,
    required this.groupId,
    required this.title,
    Set<String> doneBy = const {},
    this.createdAt,
    this.updatedAt,
  }) : _doneBy = Set.unmodifiable(doneBy) {
    if (title.trim().isEmpty) {
      throw ArgumentError(AppMessage.taskTitleRequired);
    }
  }

  Set<String> get doneBy => _doneBy;

  bool isDoneBy(String userId) => _doneBy.contains(userId);

  @override
  List<Object?> get props => [
    id,
    groupId,
    title,
    _doneBy,
    createdAt,
    updatedAt,
  ];
}
