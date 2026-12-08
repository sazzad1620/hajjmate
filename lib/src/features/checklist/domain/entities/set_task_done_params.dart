import 'package:equatable/equatable.dart';

class SetTaskDoneParams extends Equatable {
  final String taskId;
  final String userId;
  final bool isDone;

  const SetTaskDoneParams({
    required this.taskId,
    required this.userId,
    required this.isDone,
  });

  @override
  List<Object?> get props => [taskId, userId, isDone];
}
