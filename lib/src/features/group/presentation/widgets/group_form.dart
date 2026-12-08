import 'package:hajjmate/src/features/group/domain/entities/group.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/core/utils/validators.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_form_state.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/inputfields/base_input.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class GroupForm extends StatefulWidget {
  final User user;

  const GroupForm({super.key, required this.user});

  @override
  State<GroupForm> createState() => _GroupFormState();
}

class _GroupFormState extends State<GroupForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _input = TextEditingController();

  bool get _isLeader => widget.user.role == Role.leader;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    context.read<GroupFormBloc>().add(
      GroupFormSubmitted(user: widget.user, input: _input.text),
    );
  }

  Future<void> _scan() async {
    final bloc = context.read<GroupFormBloc>();
    final code = await context.push<String>(AppRoutes.qrScanner);
    if (code == null || !mounted) return;
    _input.text = code;
    bloc.add(GroupFormSubmitted(user: widget.user, input: code));
  }

  Future<void> _confirmJoin(Group group) async {
    final bloc = context.read<GroupFormBloc>();
    final textTheme = Theme.of(context).textTheme;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.joinConfirmTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(group.name, style: textTheme.headlineSmall),
            if (group.leaderName.isNotEmpty)
              Text(
                context.l10n.leaderNamed(group.leaderName),
                style: textTheme.bodyLarge,
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.joinGroup),
          ),
        ],
      ),
    );
    if (confirmed == true) {
      bloc.add(GroupJoinConfirmed(user: widget.user, code: group.joinCode));
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<GroupFormBloc, GroupFormState>(
      listener: (context, state) {
        // Going through the splash screen reloads everything for the new group.
        if (state.status == GroupFormStatus.success) {
          context.go(AppRoutes.splash);
        }
        if (state.status == GroupFormStatus.confirming) {
          _confirmJoin(state.group!);
        }
        if (state.status == GroupFormStatus.failure) {
          showAppToast(
            context,
            state.message?.text(context.l10n) ?? context.l10n.somethingWrong,
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Text(
                _isLeader
                    ? context.l10n.createGroupHint
                    : context.l10n.joinGroupHint,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),
              if (!_isLeader) ...[
                BaseButton(
                  label: context.l10n.scanQr,
                  onPressed: state.status == GroupFormStatus.submitting
                      ? null
                      : _scan,
                ),
                const SizedBox(height: 16),
                Text(context.l10n.orEnterCode, textAlign: TextAlign.center),
                const SizedBox(height: 16),
              ],
              BaseInput(
                label: _isLeader
                    ? context.l10n.groupName
                    : context.l10n.joinCode,
                controller: _input,
                validator:
                    (_isLeader ? Validators.groupName : Validators.joinCode)
                        .localized(context.l10n),
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 24),
              BaseButton(
                label: _isLeader
                    ? context.l10n.createGroup
                    : context.l10n.joinGroup,
                onPressed: _submit,
                isLoading: state.status == GroupFormStatus.submitting,
              ),
            ],
          ),
        );
      },
    );
  }
}
