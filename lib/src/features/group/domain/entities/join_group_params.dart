import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';

class JoinGroupParams extends Equatable {
  final String code;
  final User user;

  const JoinGroupParams({required this.code, required this.user});

  @override
  List<Object?> get props => [code, user];
}
