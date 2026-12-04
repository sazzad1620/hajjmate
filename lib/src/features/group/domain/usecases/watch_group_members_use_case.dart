import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/stream_use_case.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_id_params.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

class WatchGroupMembersUseCase
    implements StreamUseCase<GroupIdParams, List<GroupMember>> {
  final GroupRepository _repository;

  WatchGroupMembersUseCase(this._repository);

  @override
  Stream<Either<Failure, List<GroupMember>>> execute(GroupIdParams params) =>
      _repository.watchMembers(params.groupId);
}
