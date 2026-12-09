class AppConstants {
  AppConstants._();

  static const String appName = 'HajjMate';
  static const String packageName = 'com.sazzad.hajjmate';

  // The group of a user who has not created or joined one yet.
  static const String defaultGroupId = 'default';
  static const int maxGroupMembers = 50;

  static const double minZoneRadiusM = 100;
  static const double defaultZoneRadiusM = 150;
  static const double maxZoneRadiusM = 500;
  static const int maxZonesPerGroup = 10;

  static const int minPlaceQueryLength = 3;
  static const Duration placeSearchDebounce = Duration(milliseconds: 600);

  // With a bad connection the splash screen gives up and shows sign in.
  static const Duration sessionCheckTimeout = Duration(seconds: 10);

  static const Duration locationUpdateInterval = Duration(seconds: 30);

  static const Duration staleLocationAfter = Duration(minutes: 2);
}
