import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/core/errors/app_message.dart';
import 'package:hajjmate/src/features/language/domain/repositories/language_repository.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_bloc.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_event.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:mocktail/mocktail.dart';

class MockLanguageRepository extends Mock implements LanguageRepository {}

void main() {
  test('every message is written in both languages', () {
    final en = lookupAppLocalizations(const Locale('en'));
    final bn = lookupAppLocalizations(const Locale('bn'));

    for (final message in AppMessage.values) {
      expect(message.text(en), isNotEmpty, reason: message.name);
      expect(message.text(bn), isNot(message.text(en)), reason: message.name);
    }
  });

  test('LanguageBloc applies and remembers the chosen language', () async {
    final repository = MockLanguageRepository();
    when(() => repository.save('bn')).thenAnswer((_) async {});
    final bloc = LanguageBloc(repository);

    final changed = expectLater(bloc.stream, emits(const Locale('bn')));
    bloc.add(const LanguageChosen('bn'));
    await changed;
    await bloc.close();

    verify(() => repository.save('bn')).called(1);
  });
}
