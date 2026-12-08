import 'package:dartz/dartz.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/core/interfaces/use_case.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';

// The group behind a join code, so a Hajji can check it before joining.
class FindGroupUseCase implements UseCase<String, Group> {
  final GroupRepository _repository;

  FindGroupUseCase(this._repository);

  @override
  Future<Either<Failure, Group>> execute(String code) async {
    final found = await _repository.findByCode(JoinCode.normalize(code));
    return found.fold(
      Left.new,
      (group) => group == null
          ? const Left(ValidationFailure(message: AppMessage.noGroupWithCode))
          : Right(group),
    );
  }
}
