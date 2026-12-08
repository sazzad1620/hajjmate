import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/group/domain/entities/remove_member_params.dart';
import 'package:hajjmate/src/features/group/domain/usecases/leave_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/remove_member_use_case.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_state.dart';

class MemberActionBloc extends Bloc<MemberActionEvent, MemberActionState> {
  final LeaveGroupUseCase _leaveGroup;
  final RemoveMemberUseCase _removeMember;

  MemberActionBloc(this._leaveGroup, this._removeMember)
    : super(const MemberActionState()) {
    // After leaving, MembershipBloc notices and moves the Hajji on.
    on<GroupLeaveRequested>(
      (event, emit) => _run(emit, () => _leaveGroup.execute(event.user)),
    );
    on<MemberRemoveRequested>(
      (event, emit) => _run(
        emit,
        () => _removeMember.execute(
          RemoveMemberParams(leader: event.leader, memberId: event.memberId),
        ),
      ),
    );
  }

  Future<void> _run(
    Emitter<MemberActionState> emit,
    Future<Either<Failure, Unit>> Function() action,
  ) async {
    if (state.status == MemberActionStatus.working) return;
    emit(const MemberActionState(status: MemberActionStatus.working));
    final result = await action();
    emit(
      result.fold(
        (failure) => MemberActionState(
          status: MemberActionStatus.failure,
          message: failure.message,
        ),
        (_) => const MemberActionState(),
      ),
    );
  }
}
