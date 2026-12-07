import 'package:equatable/equatable.dart';

abstract class TaskFormEvent extends Equatable {
  const TaskFormEvent();

  @override
  List<Object?> get props => [];
}

class TaskSubmitted extends TaskFormEvent {
  final String title;

  const TaskSubmitted(this.title);

  @override
  List<Object?> get props => [title];
}

class TaskDeleted extends TaskFormEvent {
  const TaskDeleted();
}
