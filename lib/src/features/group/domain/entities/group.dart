import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';

class Group extends Equatable {
  final String id;
  final String name;
  final String joinCode;
  final String leaderId;

  // Throws [ArgumentError] when the name is blank.
  Group({
    required this.id,
    required this.name,
    required this.joinCode,
    required this.leaderId,
  }) {
    if (name.trim().isEmpty) throw ArgumentError('Enter a group name.');
  }

  bool isFull(int memberCount) => memberCount >= AppConstants.maxGroupMembers;

  @override
  List<Object?> get props => [id, name, joinCode, leaderId];
}
