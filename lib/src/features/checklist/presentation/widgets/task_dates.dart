import 'package:flutter/material.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/l10n/l10n.dart';

// "Today", "Yesterday" or the date, in the chosen language.
String dayLabel(BuildContext context, DateTime time) {
  final day = DateUtils.dateOnly(time.toLocal());
  final today = DateUtils.dateOnly(DateTime.now());
  if (day == today) return context.l10n.today;
  if (day == DateUtils.addDaysToDate(today, -1)) return context.l10n.yesterday;
  return MaterialLocalizations.of(context).formatMediumDate(day);
}

// True for the first task of each day in a list sorted by date. A task that
// is still being saved has no date yet and belongs to today.
bool startsNewDay(List<Task> tasks, int index) {
  DateTime dayOf(Task task) =>
      DateUtils.dateOnly((task.createdAt ?? DateTime.now()).toLocal());
  return index == 0 || dayOf(tasks[index]) != dayOf(tasks[index - 1]);
}

class DayHeader extends StatelessWidget {
  final Task task;

  const DayHeader({super.key, required this.task});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 8),
      child: Text(
        dayLabel(context, task.createdAt ?? DateTime.now()),
        style: Theme.of(context).textTheme.titleMedium,
      ),
    );
  }
}
