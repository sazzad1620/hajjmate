import 'package:hajjmate/src/features/checklist/presentation/widgets/task_dates.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/features/checklist/domain/entities/task.dart';
import 'package:hajjmate/src/features/group/domain/entities/group_member.dart';

// A task with its progress; open it to see each Hajji.
class TaskTile extends StatelessWidget {
  final Task task;
  final List<GroupMember> members;

  const TaskTile({super.key, required this.task, required this.members});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final done = members.where((member) => task.isDoneBy(member.id)).length;

    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        shape: const Border(),
        title: Text(task.title),
        subtitle: Text(
          [
            context.l10n.membersDone(done, members.length),
            if (task.updatedAt != null)
              context.l10n.edited(dayLabel(context, task.updatedAt!)),
          ].join('\n'),
        ),
        children: [
          if (members.isEmpty)
            ListTile(title: Text(context.l10n.noHajjiJoined)),
          for (final member in members)
            ListTile(
              dense: true,
              leading: Icon(
                task.isDoneBy(member.id)
                    ? Icons.check_circle_rounded
                    : Icons.radio_button_unchecked_rounded,
                color: task.isDoneBy(member.id)
                    ? colors.primary
                    : colors.outline,
              ),
              title: Text(member.name),
              trailing: Text(
                task.isDoneBy(member.id)
                    ? context.l10n.done
                    : context.l10n.notDone,
              ),
            ),
          TextButton.icon(
            onPressed: () => context.push(AppRoutes.taskEdit, extra: task),
            icon: const Icon(Icons.edit_rounded),
            label: Text(context.l10n.editTask),
          ),
        ],
      ),
    );
  }
}
