import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class LeaveGroupUseCase implements UseCase<User, Unit> {
  final GroupRepository _groups;
  final GroupAccessRepository _access;

  LeaveGroupUseCase(this._groups, this._access);

  @override
  Future<Either<Failure, Unit>> execute(User user) async {
    // A group cannot be left without its leader.
    if (user.role != Role.hajji || !user.hasGroup) {
      return const Left(ValidationFailure(message: AppMessage.invalidData));
    }
    final revoked = await _access.revoke(
      groupId: user.groupId,
      userId: user.id,
    );
    if (revoked.isLeft()) return revoked;
    return _groups.removeMember(userId: user.id, groupId: user.groupId);
  }
}
