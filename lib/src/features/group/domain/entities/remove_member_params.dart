import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';

class RemoveMemberParams extends Equatable {
  final User leader;
  final String memberId;

  const RemoveMemberParams({required this.leader, required this.memberId});

  @override
  List<Object?> get props => [leader, memberId];
}
