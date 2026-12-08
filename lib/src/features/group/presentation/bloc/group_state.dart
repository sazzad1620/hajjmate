import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';

enum GroupStatus { loading, noGroup, ready, failure }

class GroupState extends Equatable {
  final GroupStatus status;
  final User? user;
  final Group? group;
  final List<GroupMember> members;
  final AppMessage? message;

  const GroupState({
    this.status = GroupStatus.loading,
    this.user,
    this.group,
    this.members = const [],
    this.message,
  });

  @override
  List<Object?> get props => [status, user, group, members, message];
}
