import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/failures.dart';
import 'package:hajjmate/src/features/auth/domain/entities/hajji.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_access_repository.dart';
import 'package:hajjmate/src/features/group/domain/repositories/group_repository.dart';
import 'package:hajjmate/src/features/group/domain/usecases/ensure_group_access_use_case.dart';
import 'package:mocktail/mocktail.dart';

class MockGroupRepository extends Mock implements GroupRepository {}

class MockGroupAccessRepository extends Mock implements GroupAccessRepository {}

void main() {
  late MockGroupRepository groups;
  late MockGroupAccessRepository access;
  late EnsureGroupAccessUseCase useCase;

  Hajji hajjiIn(String groupId) => Hajji(
    id: 'u1',
    name: 'Rahim',
    phone: '01700000000',
    email: 'rahim@example.com',
    groupId: groupId,
  );

  setUp(() {
    groups = MockGroupRepository();
    access = MockGroupAccessRepository();
    useCase = EnsureGroupAccessUseCase(groups, access);
  });

  group('EnsureGroupAccessUseCase', () {
    test('does nothing for a user without a group', () async {
      final result = await useCase.execute(hajjiIn('default'));

      expect(result, const Right<Failure, Unit>(unit));
      verifyZeroInteractions(access);
    });

    test('writes the missing membership', () async {
      when(
        () => access.hasAccess(groupId: 'g1', userId: 'u1'),
      ).thenAnswer((_) async => const Right(false));
      when(() => groups.getGroup('g1')).thenAnswer(
        (_) async => Right(
          Group(id: 'g1', name: 'Dhaka', joinCode: 'ABC234', leaderId: 'l1'),
        ),
      );
      when(
        () => access.grant(
          groupId: 'g1',
          userId: 'u1',
          joinCode: 'ABC234',
          isLeader: false,
        ),
      ).thenAnswer((_) async => const Right(unit));

      final result = await useCase.execute(hajjiIn('g1'));

      expect(result, const Right<Failure, Unit>(unit));
    });
  });
}
