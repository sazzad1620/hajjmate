import 'package:hajjmate/src/features/language/domain/repositories/language_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesLanguageRepository implements LanguageRepository {
  static const String _key = 'language_code';

  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  @override
  Future<String?> load() => _preferences.getString(_key);

  @override
  Future<void> save(String languageCode) =>
      _preferences.setString(_key, languageCode);
}
