import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';

abstract class MyTasksEvent extends Equatable {
  const MyTasksEvent();

  @override
  List<Object?> get props => [];
}

class MyTasksStarted extends MyTasksEvent {
  const MyTasksStarted();
}

class MyTaskToggled extends MyTasksEvent {
  final Task task;

  const MyTaskToggled(this.task);

  @override
  List<Object?> get props => [task];
}
