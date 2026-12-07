import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class EnsureGroupAccessUseCase implements UseCase<User, Unit> {
  final GroupRepository _groups;
  final GroupAccessRepository _access;

  EnsureGroupAccessUseCase(this._groups, this._access);

  @override
  Future<Either<Failure, Unit>> execute(User user) async {
    if (!user.hasGroup) return const Right(unit);

    final existing = await _access.hasAccess(
      groupId: user.groupId,
      userId: user.id,
    );
    return existing.fold((failure) async => Left(failure), (has) async {
      if (has) return const Right(unit);
      final group = await _groups.getGroup(user.groupId);
      return group.fold(
        (failure) async => Left(failure),
        (group) => _access.grant(
          groupId: group.id,
          userId: user.id,
          joinCode: group.joinCode,
          isLeader: user.role == Role.leader,
        ),
      );
    });
  }
}
