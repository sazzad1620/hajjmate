import 'package:hajjmate/src/core/errors/app_message.dart';
// dartz has its own Task.
import 'package:dartz/dartz.dart' hide Task;
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/create_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/delete_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/update_task_params.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/create_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/delete_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/domain/usecases/update_task_use_case.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_form_event.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_form_state.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

// With an [editingTask] the form edits it, without one it creates a new task.
class TaskFormBloc extends Bloc<TaskFormEvent, TaskFormState> {
  final GetCurrentUserUseCase _getCurrentUser;
  final CreateTaskUseCase _createTask;
  final UpdateTaskUseCase _updateTask;
  final DeleteTaskUseCase _deleteTask;
  final Task? editingTask;

  TaskFormBloc(
    this._getCurrentUser,
    this._createTask,
    this._updateTask,
    this._deleteTask, {
    this.editingTask,
  }) : super(const TaskFormState()) {
    on<TaskSubmitted>(_onSubmitted);
    on<TaskDeleted>(_onDeleted);
  }

  Future<void> _onSubmitted(
    TaskSubmitted event,
    Emitter<TaskFormState> emit,
  ) async {
    emit(const TaskFormState(status: TaskFormStatus.submitting));

    final task = editingTask;
    if (task != null) {
      final result = await _updateTask.execute(
        UpdateTaskParams(task: task, title: event.title),
      );
      emit(_finished(result));
      return;
    }

    final userResult = await _getCurrentUser.execute(const NoParams());
    final user = userResult.fold((_) => null, (user) => user);
    if (user == null) {
      emit(
        const TaskFormState(
          status: TaskFormStatus.failure,
          message: AppMessage.profileLoadFailed,
        ),
      );
      return;
    }

    final result = await _createTask.execute(
      CreateTaskParams(groupId: user.groupId, title: event.title),
    );
    emit(_finished(result));
  }

  Future<void> _onDeleted(
    TaskDeleted event,
    Emitter<TaskFormState> emit,
  ) async {
    final task = editingTask;
    if (task == null) return;

    emit(const TaskFormState(status: TaskFormStatus.submitting));
    final result = await _deleteTask.execute(DeleteTaskParams(taskId: task.id));
    emit(_finished(result));
  }

  TaskFormState _finished(Either<Failure, Unit> result) {
    return result.fold(
      (failure) => TaskFormState(
        status: TaskFormStatus.failure,
        message: failure.message,
      ),
      (_) => const TaskFormState(status: TaskFormStatus.success),
    );
  }
}
