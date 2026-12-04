import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';

class CreateGroupParams extends Equatable {
  final String name;
  final User user;

  const CreateGroupParams({required this.name, required this.user});

  @override
  List<Object?> get props => [name, user];
}
