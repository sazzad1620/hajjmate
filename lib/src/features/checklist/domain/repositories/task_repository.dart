// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';

abstract class TaskRepository {
  // Every task of the group, newest first, emitted again on each change.
  Stream<Either<Failure, List<Task>>> watchTasks(String groupId);

  // The storage gives the new task its id, so [Task.id] is ignored.
  Future<Either<Failure, Unit>> createTask(Task task);

  // Saves the title only, so who has done it is not overwritten.
  Future<Either<Failure, Unit>> updateTask(Task task);

  Future<Either<Failure, Unit>> deleteTask(String taskId);

  // Succeeds offline too; the change is sent when the connection returns.
  Future<Either<Failure, Unit>> setDone({
    required String taskId,
    required String userId,
    required bool isDone,
  });
}
