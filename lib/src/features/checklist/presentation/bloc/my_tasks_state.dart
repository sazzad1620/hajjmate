import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';

enum MyTasksStatus { loading, ready, noGroup, failure }

class MyTasksState extends Equatable {
  final MyTasksStatus status;
  final List<Task> tasks;
  final String userId;
  final AppMessage? message;

  const MyTasksState({
    this.status = MyTasksStatus.loading,
    this.tasks = const [],
    this.userId = '',
    this.message,
  });

  int get doneCount => tasks.where((task) => task.isDoneBy(userId)).length;

  MyTasksState copyWith({
    MyTasksStatus? status,
    List<Task>? tasks,
    String? userId,
    AppMessage? message,
  }) {
    return MyTasksState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      userId: userId ?? this.userId,
      message: message,
    );
  }

  @override
  List<Object?> get props => [status, tasks, userId, message];
}
