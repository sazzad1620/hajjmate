import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';

enum TaskListStatus { loading, ready, failure }

class TaskListState extends Equatable {
  final TaskListStatus status;
  final List<Task> tasks;

  // The Hajjis of the group.
  final List<GroupMember> members;
  final AppMessage? message;

  const TaskListState({
    this.status = TaskListStatus.loading,
    this.tasks = const [],
    this.members = const [],
    this.message,
  });

  TaskListState copyWith({
    TaskListStatus? status,
    List<Task>? tasks,
    List<GroupMember>? members,
    AppMessage? message,
  }) {
    return TaskListState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      members: members ?? this.members,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, tasks, members, message];
}
