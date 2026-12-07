import 'package:equatable/equatable.dart';

class CreateTaskParams extends Equatable {
  final String groupId;
  final String title;

  const CreateTaskParams({required this.groupId, required this.title});

  @override
  List<Object?> get props => [groupId, title];
}
