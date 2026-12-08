import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';

abstract class GroupFormEvent extends Equatable {
  const GroupFormEvent();

  @override
  List<Object?> get props => [];
}

// A leader sends the new group's name, a Hajji sends the join code.
class GroupFormSubmitted extends GroupFormEvent {
  final User user;
  final String input;

  const GroupFormSubmitted({required this.user, required this.input});

  @override
  List<Object?> get props => [user, input];
}

class GroupJoinConfirmed extends GroupFormEvent {
  final User user;
  final String code;

  const GroupJoinConfirmed({required this.user, required this.code});

  @override
  List<Object?> get props => [user, code];
}
