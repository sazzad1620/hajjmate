import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/watch_membership_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/membership_event.dart';
import 'package:hajjmate/src/features/tracking/domain/usecases/stop_location_sharing_use_case.dart';
import 'package:hajjmate/src/features/zones/domain/usecases/clear_geofences_use_case.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

// Watches whether the Hajji is still in a group, whether they left it or the
// leader removed them. The state turns true when that happens.
class MembershipBloc extends Bloc<MembershipEvent, bool> {
  final GetCurrentUserUseCase _getCurrentUser;
  final WatchMembershipUseCase _watchMembership;
  final StopLocationSharingUseCase _stopSharing;
  final ClearGeofencesUseCase _clearGeofences;

  MembershipBloc(
    this._getCurrentUser,
    this._watchMembership,
    this._stopSharing,
    this._clearGeofences,
  ) : super(false) {
    on<MembershipWatchStarted>(_onStarted);
  }

  Future<void> _onStarted(
    MembershipWatchStarted event,
    Emitter<bool> emit,
  ) async {
    final userResult = await _getCurrentUser.execute(const NoParams());
    final user = userResult.fold((_) => null, (user) => user);
    if (user == null) return;

    var wasMember = user.hasGroup;
    await emit.onEach<Either<Failure, String>>(
      _watchMembership.execute(user.id),
      onData: (result) async {
        final groupId = result.fold((_) => null, (id) => id);
        if (groupId != AppConstants.defaultGroupId) return;
        // Also tidies up when they were removed while the app was closed.
        await _stopSharing.execute(const NoParams());
        await _clearGeofences.execute(const NoParams());
        if (wasMember && !isClosed) emit(true);
        wasMember = false;
      },
    );
  }
}
