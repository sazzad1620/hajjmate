import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class GetGroupUseCase implements UseCase<GroupIdParams, Group> {
  final GroupRepository _repository;

  GetGroupUseCase(this._repository);

  @override
  Future<Either<Failure, Group>> execute(GroupIdParams params) =>
      _repository.getGroup(params.groupId);
}
