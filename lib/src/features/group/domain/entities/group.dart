import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';

class Group extends Equatable {
  final String id;
  final String name;
  final String joinCode;
  final String leaderId;
  // Shown before joining; an outsider cannot read the leader's profile.
  final String leaderName;
  // Hajjis only; the leader is not counted.
  final int memberCount;

  // Throws [ArgumentError] when the name is blank.
  Group({
    required this.id,
    required this.name,
    required this.joinCode,
    required this.leaderId,
    this.leaderName = '',
    this.memberCount = 0,
  }) {
    if (name.trim().isEmpty) throw ArgumentError(AppMessage.groupNameRequired);
  }

  bool get isFull => memberCount >= AppConstants.maxGroupMembers;

  @override
  List<Object?> get props => [
    id,
    name,
    joinCode,
    leaderId,
    leaderName,
    memberCount,
  ];
}
