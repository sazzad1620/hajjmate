import 'package:hajjmate/src/features/auth/domain/entities/role.dart';

class AppRoutes {
  AppRoutes._();

  static const String splash = '/';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';
  static const String group = '/group';
  static const String qrScanner = '/group/scan';

  static const String leaderMap = '/leader/map';
  static const String leaderZones = '/leader/zones';
  static const String zoneForm = '/leader/zones/new';
  static const String zoneEdit = '/leader/zones/edit';
  static const String leaderAlerts = '/leader/alerts';
  static const String sosLocation = '/leader/alerts/sos';
  static const String leaderMore = '/leader/more';
  static const String checklist = '/leader/checklist';
  static const String taskForm = '/leader/checklist/new';
  static const String taskEdit = '/leader/checklist/edit';

  static const String hajjiHome = '/hajji/home';
  static const String hajjiMap = '/hajji/map';
  static const String hajjiTasks = '/hajji/tasks';
  static const String hajjiProfile = '/hajji/profile';

  static String homeFor(Role role) {
    return switch (role) {
      Role.leader => leaderMap,
      Role.hajji => hajjiHome,
    };
  }
}
