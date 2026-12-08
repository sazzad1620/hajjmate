import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/domain/entities/remove_member_params.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class RemoveMemberUseCase implements UseCase<RemoveMemberParams, Unit> {
  final GroupRepository _groups;
  final GroupAccessRepository _access;

  RemoveMemberUseCase(this._groups, this._access);

  @override
  Future<Either<Failure, Unit>> execute(RemoveMemberParams params) async {
    final leader = params.leader;
    if (leader.role != Role.leader || !leader.hasGroup) {
      return const Left(ValidationFailure(message: AppMessage.invalidData));
    }
    final revoked = await _access.revoke(
      groupId: leader.groupId,
      userId: params.memberId,
    );
    if (revoked.isLeft()) return revoked;
    return _groups.removeMember(
      userId: params.memberId,
      groupId: leader.groupId,
    );
  }
}
