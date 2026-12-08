import 'package:hajjmate/src/l10n/l10n.dart';

class TimeFormatter {
  TimeFormatter._();

  static String clock(DateTime time) {
    final local = time.toLocal();
    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  static String ago(DateTime time, AppLocalizations l10n, {DateTime? now}) {
    final difference = (now ?? DateTime.now()).difference(time);
    if (difference.inMinutes < 1) return l10n.justNow;
    if (difference.inMinutes < 60) return l10n.minutesAgo(difference.inMinutes);
    if (difference.inHours < 24) return l10n.hoursAgo(difference.inHours);
    return l10n.daysAgo(difference.inDays);
  }
}
