import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/get_current_user_use_case.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';
import 'package:hajjmate/src/features/group/domain/usecases/get_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/watch_group_members_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_state.dart';
import 'package:hajjmate/src/shared/models/no_params.dart';

class GroupBloc extends Bloc<GroupEvent, GroupState> {
  final GetCurrentUserUseCase _getCurrentUser;
  final GetGroupUseCase _getGroup;
  final WatchGroupMembersUseCase _watchMembers;

  GroupBloc(this._getCurrentUser, this._getGroup, this._watchMembers)
    : super(const GroupState()) {
    on<GroupStarted>(_onStarted);
  }

  Future<void> _onStarted(GroupStarted event, Emitter<GroupState> emit) async {
    final userResult = await _getCurrentUser.execute(const NoParams());
    final user = userResult.fold((_) => null, (user) => user);
    if (user == null) {
      emit(
        const GroupState(
          status: GroupStatus.failure,
          message: AppMessage.profileLoadFailed,
        ),
      );
      return;
    }
    if (!user.hasGroup) {
      emit(GroupState(status: GroupStatus.noGroup, user: user));
      return;
    }

    final params = GroupIdParams(groupId: user.groupId);
    final groupResult = await _getGroup.execute(params);
    final group = groupResult.fold((_) => null, (group) => group);
    if (group == null) {
      emit(
        GroupState(
          status: GroupStatus.failure,
          user: user,
          message: groupResult.fold((failure) => failure.message, (_) => null),
        ),
      );
      return;
    }

    await emit.forEach<Either<Failure, List<GroupMember>>>(
      _watchMembers.execute(params),
      onData: (result) => result.fold(
        (failure) => GroupState(
          status: GroupStatus.failure,
          user: user,
          message: failure.message,
        ),
        (members) => GroupState(
          status: GroupStatus.ready,
          user: user,
          group: group,
          members: members,
        ),
      ),
    );
  }
}
