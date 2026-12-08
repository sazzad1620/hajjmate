import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/core/utils/validators.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_form_bloc.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_form_event.dart';
import 'package:hajjmate/src/features/checklist/presentation/bloc/task_form_state.dart';
import 'package:hajjmate/src/shared/theme/app_colors.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/inputfields/base_input.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class ScreenTaskForm extends StatefulWidget {
  const ScreenTaskForm({super.key});

  @override
  State<ScreenTaskForm> createState() => _ScreenTaskFormState();
}

class _ScreenTaskFormState extends State<ScreenTaskForm> {
  final _formKey = GlobalKey<FormState>();
  late final _titleController = TextEditingController(
    text: context.read<TaskFormBloc>().editingTask?.title,
  );

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<TaskFormBloc>().add(TaskSubmitted(_titleController.text));
  }

  Future<void> _confirmDelete() async {
    final bloc = context.read<TaskFormBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.deleteTaskTitle),
        content: Text(context.l10n.deleteTaskBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: Text(context.l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed == true) bloc.add(const TaskDeleted());
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = context.read<TaskFormBloc>().editingTask != null;

    return BlocConsumer<TaskFormBloc, TaskFormState>(
      listener: (context, state) {
        if (state.status == TaskFormStatus.success) context.pop();
        if (state.status == TaskFormStatus.failure) {
          showAppToast(
            context,
            state.message?.text(context.l10n) ?? context.l10n.taskSaveFailed,
          );
        }
      },
      builder: (context, state) {
        final isSubmitting = state.status == TaskFormStatus.submitting;

        return Scaffold(
          appBar: AppBar(
            title: Text(
              isEditing ? context.l10n.editTask : context.l10n.newTask,
            ),
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    BaseInput(
                      label: context.l10n.task,
                      controller: _titleController,
                      validator: Validators.taskTitle.localized(context.l10n),
                      textInputAction: TextInputAction.done,
                    ),
                    const SizedBox(height: 16),
                    BaseButton(
                      label: context.l10n.saveTask,
                      isLoading: isSubmitting,
                      onPressed: _submit,
                    ),
                    if (isEditing)
                      TextButton(
                        onPressed: isSubmitting ? null : _confirmDelete,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.danger,
                        ),
                        child: Text(context.l10n.deleteTask),
                      ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
