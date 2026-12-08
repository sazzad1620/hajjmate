abstract class LanguageRepository {
  // The chosen language code, or null when the user has not chosen one.
  Future<String?> load();

  Future<void> save(String languageCode);
}
