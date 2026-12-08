import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';

// A copy of the membership where live locations and alerts are stored, because
// the rules there cannot read the group data.
abstract class GroupAccessRepository {
  Future<Either<Failure, bool>> hasAccess({
    required String groupId,
    required String userId,
  });

  Future<Either<Failure, Unit>> grant({
    required String groupId,
    required String userId,
    required String joinCode,
    required bool isLeader,
  });

  // Removes the member's access and their live location.
  Future<Either<Failure, Unit>> revoke({
    required String groupId,
    required String userId,
  });
}
