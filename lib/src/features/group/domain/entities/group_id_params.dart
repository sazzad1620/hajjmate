import 'package:equatable/equatable.dart';

class GroupIdParams extends Equatable {
  final String groupId;

  const GroupIdParams({required this.groupId});

  @override
  List<Object?> get props => [groupId];
}
