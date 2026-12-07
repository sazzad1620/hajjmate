// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/stream_use_case.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/repositories/task_repository.dart';

class WatchTasksUseCase implements StreamUseCase<GroupIdParams, List<Task>> {
  final TaskRepository _repository;

  WatchTasksUseCase(this._repository);

  @override
  Stream<Either<Failure, List<Task>>> execute(GroupIdParams params) =>
      _repository.watchTasks(params.groupId);
}
