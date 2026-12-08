import 'package:hajjmate/src/core/errors/app_message.dart';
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
        ValidationFailure(message: AppMessage.onlyHajjiCanJoin),
      );
    }
    if (params.user.hasGroup) {
      return const Left(ValidationFailure(message: AppMessage.alreadyInGroup));
    }

    final found = await _repository.findByCode(JoinCode.normalize(params.code));
    return found.fold((failure) async => Left(failure), (group) async {
      if (group == null) {
        return const Left(
          ValidationFailure(message: AppMessage.noGroupWithCode),
        );
      }
      if (group.isFull) {
        return const Left(ValidationFailure(message: AppMessage.groupFull));
      }
      return _repository.addMember(userId: params.user.id, group: group);
    });
  }
}
