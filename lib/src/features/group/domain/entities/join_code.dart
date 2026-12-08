import 'dart:math';

class JoinCode {
  static const int length = 6;

  // Without 0, O, 1 and I, which are easy to confuse when read aloud.
  static const String alphabet = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  // Marks a QR code as ours, so another QR is not taken for a join code.
  static const String _qrPrefix = 'hajjmate:';

  final Random _random;

  JoinCode([Random? random]) : _random = random ?? Random.secure();

  String generate() => List.generate(
    length,
    (_) => alphabet[_random.nextInt(alphabet.length)],
  ).join();

  static String toQr(String code) => '$_qrPrefix$code';

  // The join code inside a scanned text, or null when it is not our QR.
  static String? fromQr(String text) {
    if (!text.startsWith(_qrPrefix)) return null;
    final code = text.substring(_qrPrefix.length);
    final isValid =
        code.length == length && code.split('').every(alphabet.contains);
    return isValid ? code : null;
  }

  static String normalize(String input) =>
      input.replaceAll(' ', '').toUpperCase();
}
