import 'package:hajjmate/src/core/errors/app_message.dart';
// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/watch_tasks_use_case.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_list_event.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_list_state.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';
import 'package:hajjmate/src/features/group/domain/usecases/watch_group_members_use_case.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

class TaskListBloc extends Bloc<TaskListEvent, TaskListState> {
  final GetCurrentUserUseCase _getCurrentUser;
  final WatchTasksUseCase _watchTasks;
  final WatchGroupMembersUseCase _watchMembers;

  TaskListBloc(this._getCurrentUser, this._watchTasks, this._watchMembers)
    : super(const TaskListState()) {
    on<TaskListStarted>(_onStarted);
  }

  Future<void> _onStarted(
    TaskListStarted event,
    Emitter<TaskListState> emit,
  ) async {
    final userResult = await _getCurrentUser.execute(const NoParams());
    final user = userResult.fold((_) => null, (user) => user);
    if (user == null) {
      emit(
        const TaskListState(
          status: TaskListStatus.failure,
          message: AppMessage.profileLoadFailed,
        ),
      );
      return;
    }

    if (!user.hasGroup) {
      emit(const TaskListState(status: TaskListStatus.ready));
      return;
    }

    final params = GroupIdParams(groupId: user.groupId);
    await Future.wait([
      emit.forEach<Either<Failure, List<Task>>>(
        _watchTasks.execute(params),
        onData: (result) => result.fold(
          _failed,
          (tasks) => state.copyWith(status: TaskListStatus.ready, tasks: tasks),
        ),
      ),
      emit.forEach<Either<Failure, List<GroupMember>>>(
        _watchMembers.execute(params),
        onData: (result) =>
            result.fold(_failed, (members) => state.copyWith(members: members)),
      ),
    ]);
  }

  TaskListState _failed(Failure failure) =>
      state.copyWith(status: TaskListStatus.failure, message: failure.message);
}
