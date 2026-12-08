import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/stream_use_case.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

// The parameter is the user's id; each value is that user's group id.
class WatchMembershipUseCase implements StreamUseCase<String, String> {
  final GroupRepository _repository;

  WatchMembershipUseCase(this._repository);

  @override
  Stream<Either<Failure, String>> execute(String userId) =>
      _repository.watchGroupIdOf(userId);
}
