import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';

enum MemberActionStatus { idle, working, failure }

class MemberActionState extends Equatable {
  final MemberActionStatus status;
  final AppMessage? message;

  const MemberActionState({
    this.status = MemberActionStatus.idle,
    this.message,
  });

  @override
  List<Object?> get props => [status, message];
}
