import 'dart:ui';

import 'package:hajjmate/src/features/language/data/repositories/shared_preferences_language_repository.dart';
import 'package:hajjmate/src/l10n/l10n.dart';

// For text shown without a screen, such as notifications from the background.
Future<AppLocalizations> loadLocalizations() async {
  final code =
      await SharedPreferencesLanguageRepository().load() ??
      PlatformDispatcher.instance.locale.languageCode;
  return lookupAppLocalizations(Locale(code == 'bn' ? 'bn' : 'en'));
}
