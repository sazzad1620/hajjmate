import 'package:hajjmate/src/core/errors/app_message.dart';
// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/update_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';

class UpdateTaskUseCase implements UseCase<UpdateTaskParams, Unit> {
  final TaskRepository _repository;

  UpdateTaskUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> execute(UpdateTaskParams params) async {
    // Saving without a change must not mark the task as edited.
    if (params.title.trim() == params.task.title) return const Right(unit);

    final Task task;
    try {
      task = Task(
        id: params.task.id,
        groupId: params.task.groupId,
        title: params.title.trim(),
        doneBy: params.task.doneBy,
        createdAt: params.task.createdAt,
      );
    } on ArgumentError catch (e) {
      return Left(ValidationFailure(message: e.message as AppMessage));
    }
    return _repository.updateTask(task);
  }
}
