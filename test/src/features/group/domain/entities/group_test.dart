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
      expect(groupNamed('Dhaka').isFull(49), isFalse);
      expect(groupNamed('Dhaka').isFull(50), isTrue);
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
