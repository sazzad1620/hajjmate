import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/entities/hajji.dart';
import 'package:hajjmate/src/features/auth/domain/entities/leader.dart';
import 'package:hajjmate/src/features/group/domain/entities/create_group_params.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_group_params.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';
import 'package:hajjmate/src/features/group/domain/usecases/create_group_use_case.dart';
import 'package:hajjmate/src/features/group/domain/usecases/join_group_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockGroupRepository extends Mock implements GroupRepository {}

class FakeGroup extends Fake implements Group {}

void main() {
  late MockGroupRepository repository;

  const leader = Leader(
    id: 'l1',
    name: 'Karim',
    phone: '01700000001',
    email: 'karim@example.com',
    groupId: 'default',
  );
  const hajji = Hajji(
    id: 'u1',
    name: 'Rahim',
    phone: '01700000000',
    email: 'rahim@example.com',
    groupId: 'default',
  );
  final dhaka = Group(
    id: 'g1',
    name: 'Dhaka',
    joinCode: 'ABC234',
    leaderId: 'l1',
  );

  setUpAll(() => registerFallbackValue(FakeGroup()));

  setUp(() => repository = MockGroupRepository());

  group('CreateGroupUseCase', () {
    test('tries a new code when the first one is taken', () async {
      final answers = [false, true];
      when(
        () => repository.createGroup(any()),
      ).thenAnswer((_) async => Right(answers.removeAt(0)));

      final result = await CreateGroupUseCase(
        repository,
        JoinCode(),
      ).execute(const CreateGroupParams(name: 'Dhaka', user: leader));

      expect(result.isRight(), isTrue);
      verify(() => repository.createGroup(any())).called(2);
    });

    test('refuses a Hajji', () async {
      final result = await CreateGroupUseCase(
        repository,
        JoinCode(),
      ).execute(const CreateGroupParams(name: 'Dhaka', user: hajji));

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.createGroup(any()));
    });
  });

  group('JoinGroupUseCase', () {
    const params = JoinGroupParams(code: 'abc234', user: hajji);

    void groupHas(int members) {
      when(
        () => repository.findByCode('ABC234'),
      ).thenAnswer((_) async => Right(dhaka));
      when(
        () => repository.countMembers('g1'),
      ).thenAnswer((_) async => Right(members));
      when(
        () => repository.addMember(userId: 'u1', groupId: 'g1'),
      ).thenAnswer((_) async => const Right(unit));
    }

    test('adds the Hajji to the group of the code', () async {
      groupHas(3);

      final result = await JoinGroupUseCase(repository).execute(params);

      expect(result, const Right<Failure, Unit>(unit));
    });

    test('refuses a full group', () async {
      groupHas(50);

      final result = await JoinGroupUseCase(repository).execute(params);

      expect(result.isLeft(), isTrue);
      verifyNever(() => repository.addMember(userId: 'u1', groupId: 'g1'));
    });

    test('refuses an unknown code', () async {
      when(
        () => repository.findByCode('ABC234'),
      ).thenAnswer((_) async => const Right(null));

      final result = await JoinGroupUseCase(repository).execute(params);

      expect(result.isLeft(), isTrue);
    });
  });
}
