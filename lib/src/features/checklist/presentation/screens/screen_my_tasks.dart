import 'package:hajjmate/src/features/checklist/presentation/widgets/task_dates.dart';
import 'package:hajjmate/src/shared/widgets/layouts/load_failure.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_bloc.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_event.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/my_tasks_state.dart';
import 'package:hajjmate/src/features/group/presentation/widgets/no_group_card.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class ScreenMyTasks extends StatelessWidget {
  const ScreenMyTasks({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: BlocConsumer<MyTasksBloc, MyTasksState>(
            listenWhen: (before, after) =>
                after.message != null && after.status == MyTasksStatus.ready,
            listener: (context, state) =>
                showAppToast(context, state.message!.text(context.l10n)),
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(context.l10n.tasks, style: textTheme.headlineMedium),
                  const SizedBox(height: 4),
                  if (state.tasks.isNotEmpty)
                    Text(
                      context.l10n.doneOf(state.doneCount, state.tasks.length),
                      style: textTheme.titleMedium,
                    ),
                  const SizedBox(height: 16),
                  Expanded(child: _Body(state: state)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final MyTasksState state;

  const _Body({required this.state});

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case MyTasksStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case MyTasksStatus.failure:
        return LoadFailure(
          message:
              state.message?.text(context.l10n) ?? context.l10n.tasksLoadFailed,
          onRetry: () =>
              context.read<MyTasksBloc>().add(const MyTasksStarted()),
        );
      case MyTasksStatus.noGroup:
        return const Align(
          alignment: Alignment.topCenter,
          child: NoGroupCard(),
        );
      case MyTasksStatus.ready:
        if (state.tasks.isEmpty) {
          return Center(child: Text(context.l10n.noTasksYet));
        }
        return ListView.separated(
          // Lets the last task scroll above the floating bottom bar.
          padding: const EdgeInsets.only(bottom: 96),
          itemCount: state.tasks.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (context, index) {
            final task = state.tasks[index];
            final updatedAt = task.updatedAt;
            final card = Card(
              margin: EdgeInsets.zero,
              child: CheckboxListTile(
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                title: Text(
                  task.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                subtitle: updatedAt == null
                    ? null
                    : Text(context.l10n.edited(dayLabel(context, updatedAt))),
                value: task.isDoneBy(state.userId),
                onChanged: (_) =>
                    context.read<MyTasksBloc>().add(MyTaskToggled(task)),
              ),
            );
            return Column(
              key: ValueKey(task.id),
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (startsNewDay(state.tasks, index)) DayHeader(task: task),
                card,
              ],
            );
          },
        );
    }
  }
}
