import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';

void main() {
  test('reads back the code from our QR', () {
    expect(JoinCode.fromQr(JoinCode.toQr('ABC234')), 'ABC234');
  });

  test('rejects any other QR', () {
    expect(JoinCode.fromQr('ABC234'), isNull);
    expect(JoinCode.fromQr('https://example.com'), isNull);
    expect(JoinCode.fromQr('hajjmate:ABC'), isNull);
    expect(JoinCode.fromQr('hajjmate:ABC10O'), isNull);
  });
}
