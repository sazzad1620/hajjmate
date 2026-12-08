import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/set_task_done_params.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';

class SetTaskDoneUseCase implements UseCase<SetTaskDoneParams, Unit> {
  final TaskRepository _repository;

  SetTaskDoneUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> execute(SetTaskDoneParams params) =>
      _repository.setDone(
        taskId: params.taskId,
        userId: params.userId,
        isDone: params.isDone,
      );
}
