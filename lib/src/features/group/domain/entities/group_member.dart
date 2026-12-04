import 'package:equatable/equatable.dart';

class GroupMember extends Equatable {
  final String id;
  final String name;

  const GroupMember({required this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}
