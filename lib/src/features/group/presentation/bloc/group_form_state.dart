import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';

enum GroupFormStatus { editing, submitting, success, failure }

class GroupFormState extends Equatable {
  final GroupFormStatus status;
  final AppMessage? message;

  const GroupFormState({this.status = GroupFormStatus.editing, this.message});

  @override
  List<Object?> get props => [status, message];
}
