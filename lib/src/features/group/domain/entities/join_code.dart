import 'dart:math';

class JoinCode {
  static const int length = 6;

  // Without 0, O, 1 and I, which are easy to confuse when read aloud.
  static const String alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  final Random _random;

  JoinCode([Random? random]) : _random = random ?? Random.secure();

  String generate() => List.generate(
    length,
    (_) => alphabet[_random.nextInt(alphabet.length)],
  ).join();

  static String normalize(String input) =>
      input.replaceAll(' ', '').toUpperCase();
}
