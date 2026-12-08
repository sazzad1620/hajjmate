import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/domain/entities/create_group_params.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class CreateGroupUseCase implements UseCase<CreateGroupParams, Unit> {
  static const int _attempts = 5;

  final GroupRepository _repository;
  final JoinCode _joinCode;

  CreateGroupUseCase(this._repository, this._joinCode);

  @override
  Future<Either<Failure, Unit>> execute(CreateGroupParams params) async {
    if (params.user.role != Role.leader) {
      return const Left(
        ValidationFailure(message: AppMessage.onlyLeaderCanCreate),
      );
    }
    if (params.user.hasGroup) {
      return const Left(
        ValidationFailure(message: AppMessage.alreadyHaveGroup),
      );
    }

    // A taken code is very unlikely, so a few new ones are enough.
    for (var attempt = 0; attempt < _attempts; attempt++) {
      final Group group;
      try {
        group = Group(
          id: '',
          name: params.name.trim(),
          joinCode: _joinCode.generate(),
          leaderId: params.user.id,
          leaderName: params.user.name,
        );
      } on ArgumentError catch (e) {
        return Left(ValidationFailure(message: e.message as AppMessage));
      }
      final result = await _repository.createGroup(group);
      if (result.isLeft() || result.getOrElse(() => false)) {
        return result.map((_) => unit);
      }
    }
    return const Left(UnknownFailure());
  }
}
