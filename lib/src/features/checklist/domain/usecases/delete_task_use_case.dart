// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/delete_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';

class DeleteTaskUseCase implements UseCase<DeleteTaskParams, Unit> {
  final TaskRepository _repository;

  DeleteTaskUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> execute(DeleteTaskParams params) =>
      _repository.deleteTask(params.taskId);
}
