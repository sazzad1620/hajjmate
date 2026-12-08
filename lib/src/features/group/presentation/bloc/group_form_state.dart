import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';

enum GroupFormStatus { editing, submitting, confirming, success, failure }

class GroupFormState extends Equatable {
  final GroupFormStatus status;
  final AppMessage? message;

  // The group waiting for the Hajji's yes.
  final Group? group;

  const GroupFormState({
    this.status = GroupFormStatus.editing,
    this.message,
    this.group,
  });

  @override
  List<Object?> get props => [status, message, group];
}
