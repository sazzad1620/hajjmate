import 'package:hajjmate/src/core/errors/app_message.dart';
// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/set_task_done_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/set_task_done_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/watch_tasks_use_case.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_event.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_state.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

class MyTasksBloc extends Bloc<MyTasksEvent, MyTasksState> {
  final GetCurrentUserUseCase _getCurrentUser;
  final WatchTasksUseCase _watchTasks;
  final SetTaskDoneUseCase _setTaskDone;

  MyTasksBloc(this._getCurrentUser, this._watchTasks, this._setTaskDone)
    : super(const MyTasksState()) {
    on<MyTasksStarted>(_onStarted);
    on<MyTaskToggled>(_onToggled);
  }

  Future<void> _onStarted(
    MyTasksStarted event,
    Emitter<MyTasksState> emit,
  ) async {
    final userResult = await _getCurrentUser.execute(const NoParams());
    final user = userResult.fold((_) => null, (user) => user);
    if (user == null) {
      emit(
        const MyTasksState(
          status: MyTasksStatus.failure,
          message: AppMessage.profileLoadFailed,
        ),
      );
      return;
    }

    if (!user.hasGroup) {
      emit(const MyTasksState(status: MyTasksStatus.noGroup));
      return;
    }

    emit(state.copyWith(userId: user.id));
    await emit.forEach<Either<Failure, List<Task>>>(
      _watchTasks.execute(GroupIdParams(groupId: user.groupId)),
      onData: (result) => result.fold(
        (failure) => state.copyWith(
          status: MyTasksStatus.failure,
          message: failure.message,
        ),
        (tasks) => state.copyWith(status: MyTasksStatus.ready, tasks: tasks),
      ),
    );
  }

  // The task stream shows the new value, so only a failure is emitted here.
  Future<void> _onToggled(
    MyTaskToggled event,
    Emitter<MyTasksState> emit,
  ) async {
    final result = await _setTaskDone.execute(
      SetTaskDoneParams(
        taskId: event.task.id,
        userId: state.userId,
        isDone: !event.task.isDoneBy(state.userId),
      ),
    );
    result.fold(
      (failure) => emit(state.copyWith(message: failure.message)),
      (_) {},
    );
  }
}
