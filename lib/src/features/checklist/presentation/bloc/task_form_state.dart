import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';

enum TaskFormStatus { editing, submitting, success, failure }

class TaskFormState extends Equatable {
  final TaskFormStatus status;
  final AppMessage? message;

  const TaskFormState({this.status = TaskFormStatus.editing, this.message});

  @override
  List<Object?> get props => [status, message];
}
