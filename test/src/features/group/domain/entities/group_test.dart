import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';

void main() {
  Group groupNamed(String name) =>
      Group(id: 'g1', name: name, joinCode: 'ABC234', leaderId: 'l1');

  group('Group', () {
    test('cannot have a blank name', () {
      expect(() => groupNamed('  '), throwsArgumentError);
    });

    test('is full at 50 members', () {
      Group withMembers(int count) => Group(
        id: 'g1',
        name: 'Dhaka',
        joinCode: 'ABC234',
        leaderId: 'l1',
        memberCount: count,
      );

      expect(withMembers(49).isFull, isFalse);
      expect(withMembers(50).isFull, isTrue);
    });
  });

  group('JoinCode', () {
    test('generates six characters of its alphabet', () {
      final code = JoinCode(Random(1)).generate();

      expect(code.length, JoinCode.length);
      expect(code.split('').every(JoinCode.alphabet.contains), isTrue);
    });

    test('ignores spaces and letter case when read', () {
      expect(JoinCode.normalize(' abc 234 '), 'ABC234');
    });
  });
}
