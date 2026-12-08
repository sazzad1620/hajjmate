import 'package:hajjmate/src/features/checklist/presentation/widgets/task_dates.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_list_event.dart';
import 'package:hajjmate/src/shared/widgets/layouts/load_failure.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_list_bloc.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_list_state.dart';
import 'package:hajjmate/src/features/checklist/presentation/widgets/task_tile.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';

class ScreenChecklist extends StatelessWidget {
  const ScreenChecklist({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.checklist)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: BlocBuilder<TaskListBloc, TaskListState>(
                  builder: (context, state) => _Body(state: state),
                ),
              ),
              const SizedBox(height: 16),
              BaseButton(
                label: context.l10n.addTask,
                onPressed: () => context.push(AppRoutes.taskForm),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  final TaskListState state;

  const _Body({required this.state});

  @override
  Widget build(BuildContext context) {
    switch (state.status) {
      case TaskListStatus.loading:
        return const Center(child: CircularProgressIndicator());
      case TaskListStatus.failure:
        return LoadFailure(
          message:
              state.message?.text(context.l10n) ?? context.l10n.tasksLoadFailed,
          onRetry: () =>
              context.read<TaskListBloc>().add(const TaskListStarted()),
        );
      case TaskListStatus.ready:
        if (state.tasks.isEmpty) {
          return Center(child: Text(context.l10n.noTasksYet));
        }
        return ListView.separated(
          itemCount: state.tasks.length,
          separatorBuilder: (_, _) => const SizedBox(height: 8),
          itemBuilder: (_, index) => Column(
            key: ValueKey(state.tasks[index].id),
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (startsNewDay(state.tasks, index))
                DayHeader(task: state.tasks[index]),
              TaskTile(task: state.tasks[index], members: state.members),
            ],
          ),
        );
    }
  }
}
