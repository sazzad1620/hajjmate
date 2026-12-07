import 'package:equatable/equatable.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';

class UpdateTaskParams extends Equatable {
  final Task task;
  final String title;

  const UpdateTaskParams({required this.task, required this.title});

  @override
  List<Object?> get props => [task, title];
}
