import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';

abstract class MemberActionEvent extends Equatable {
  const MemberActionEvent();

  @override
  List<Object?> get props => [];
}

class GroupLeaveRequested extends MemberActionEvent {
  final User user;

  const GroupLeaveRequested(this.user);

  @override
  List<Object?> get props => [user];
}

class MemberRemoveRequested extends MemberActionEvent {
  final User leader;
  final String memberId;

  const MemberRemoveRequested({required this.leader, required this.memberId});

  @override
  List<Object?> get props => [leader, memberId];
}
