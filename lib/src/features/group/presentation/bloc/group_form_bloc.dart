import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/features/group/domain/usecases/find_group_use_case.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/alerts/domain/usecases/stop_alert_monitoring_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/domain/entities/create_group_params.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_group_params.dart';
import 'package:hajjmate/src/features/group/domain/usecases/create_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/join_group_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_state.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/stop_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/clear_geofences_use_case.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

class GroupFormBloc extends Bloc<GroupFormEvent, GroupFormState> {
  final CreateGroupUseCase _createGroup;
  final JoinGroupUseCase _joinGroup;
  final FindGroupUseCase _findGroup;
  final StopLocationSharingUseCase _stopSharing;
  final StopAlertMonitoringUseCase _stopAlertMonitoring;
  final ClearGeofencesUseCase _clearGeofences;

  GroupFormBloc(
    this._createGroup,
    this._joinGroup,
    this._findGroup,
    this._stopSharing,
    this._stopAlertMonitoring,
    this._clearGeofences,
  ) : super(const GroupFormState()) {
    on<GroupFormSubmitted>(_onSubmitted);
    on<GroupJoinConfirmed>(_onJoinConfirmed);
  }

  Future<void> _onSubmitted(
    GroupFormSubmitted event,
    Emitter<GroupFormState> emit,
  ) async {
    emit(const GroupFormState(status: GroupFormStatus.submitting));
    if (event.user.role == Role.leader) {
      await _finish(
        emit,
        await _createGroup.execute(
          CreateGroupParams(name: event.input, user: event.user),
        ),
      );
      return;
    }

    // A Hajji sees whose group it is before joining.
    final found = await _findGroup.execute(event.input);
    emit(
      found.fold(
        (failure) => GroupFormState(
          status: GroupFormStatus.failure,
          message: failure.message,
        ),
        (group) =>
            GroupFormState(status: GroupFormStatus.confirming, group: group),
      ),
    );
  }

  Future<void> _onJoinConfirmed(
    GroupJoinConfirmed event,
    Emitter<GroupFormState> emit,
  ) async {
    emit(const GroupFormState(status: GroupFormStatus.submitting));
    await _finish(
      emit,
      await _joinGroup.execute(
        JoinGroupParams(code: event.code, user: event.user),
      ),
    );
  }

  Future<void> _finish(
    Emitter<GroupFormState> emit,
    Either<Failure, Unit> result,
  ) async {
    final failure = result.fold((failure) => failure, (_) => null);
    if (failure != null) {
      emit(
        GroupFormState(
          status: GroupFormStatus.failure,
          message: failure.message,
        ),
      );
      return;
    }

    // Everything running in the background still belongs to the old group.
    await _stopSharing.execute(const NoParams());
    await _stopAlertMonitoring.execute(const NoParams());
    await _clearGeofences.execute(const NoParams());
    emit(const GroupFormState(status: GroupFormStatus.success));
  }
}
