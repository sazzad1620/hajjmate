import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_group_params.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class JoinGroupUseCase implements UseCase<JoinGroupParams, Unit> {
  final GroupRepository _repository;

  JoinGroupUseCase(this._repository);

  @override
  Future<Either<Failure, Unit>> execute(JoinGroupParams params) async {
    if (params.user.role != Role.hajji) {
      return const Left(
        ValidationFailure(message: 'Only a Hajji can join a group.'),
      );
    }
    if (params.user.hasGroup) {
      return const Left(
        ValidationFailure(message: 'You are already in a group.'),
      );
    }

    final found = await _repository.findByCode(JoinCode.normalize(params.code));
    return found.fold((failure) async => Left(failure), (group) async {
      if (group == null) {
        return const Left(
          ValidationFailure(message: 'No group has this code.'),
        );
      }
      final count = await _repository.countMembers(group.id);
      return count.fold((failure) async => Left(failure), (members) async {
        // Checked in the app only: there is no server to enforce the cap.
        if (group.isFull(members)) {
          return const Left(ValidationFailure(message: 'This group is full.'));
        }
        return _repository.addMember(userId: params.user.id, groupId: group.id);
      });
    });
  }
}
