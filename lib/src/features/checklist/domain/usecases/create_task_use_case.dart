import 'package:hajjmate/src/core/errors/app_message.dart';
// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/create_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';

class CreateTaskUseCase implements UseCase<CreateTaskParams, Unit> {
  final TaskRepository _repository;

  CreateTaskUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> execute(CreateTaskParams params) async {
    if (params.groupId == AppConstants.defaultGroupId) {
      return const Left(
        ValidationFailure(message: AppMessage.createGroupFirst),
      );
    }
    final Task task;
    try {
      task = Task(id: '', groupId: params.groupId, title: params.title.trim());
    } on ArgumentError catch (e) {
      return Left(ValidationFailure(message: e.message as AppMessage));
    }
    return _repository.createTask(task);
  }
}
