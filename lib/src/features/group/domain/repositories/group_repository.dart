import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';

abstract class GroupRepository {
  // Saves the group and puts its leader in it. False when the join code is
  // already used. The storage gives the id, so [Group.id] is ignored.
  Future<Either<Failure, bool>> createGroup(Group group);

  Future<Either<Failure, Group>> getGroup(String groupId);

  // Null when no group has this code.
  Future<Either<Failure, Group?>> findByCode(String code);

  // Puts a Hajji in the group and counts them. Fails when the group is full.
  Future<Either<Failure, Unit>> addMember({
    required String userId,
    required Group group,
  });

  Stream<Either<Failure, List<GroupMember>>> watchMembers(String groupId);

  // Takes a Hajji out of the group and counts them out.
  Future<Either<Failure, Unit>> removeMember({
    required String userId,
    required String groupId,
  });

  // The user's group id as the server has it, emitted again when it changes.
  Stream<Either<Failure, String>> watchGroupIdOf(String userId);
}
