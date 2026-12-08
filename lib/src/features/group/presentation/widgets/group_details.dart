import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/theme/app_colors.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_bloc.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:hajjmate/src/features/group/domain/entities/join_code.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_state.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class GroupDetails extends StatelessWidget {
  final GroupState state;

  const GroupDetails({super.key, required this.state});

  Future<void> _copy(BuildContext context, String code) async {
    await Clipboard.setData(ClipboardData(text: code));
    if (context.mounted) showAppToast(context, context.l10n.codeCopied);
  }

  Future<void> _confirm(
    BuildContext context, {
    required String title,
    required String body,
    required String action,
    required MemberActionEvent event,
  }) async {
    final bloc = context.read<MemberActionBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(body),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: AppColors.danger),
            child: Text(action),
          ),
        ],
      ),
    );
    if (confirmed == true) bloc.add(event);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final group = state.group!;
    final isLeader = state.user?.role == Role.leader;

    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Text(group.name, style: textTheme.headlineMedium),
        if (isLeader) ...[
          const SizedBox(height: 16),
          // The same box as the join code below it.
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Center(
                child: QrImageView(
                  data: JoinCode.toQr(group.joinCode),
                  size: 220,
                  // A scanner needs a light background around the code.
                  backgroundColor: Colors.white,
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(context.l10n.scanToJoin, textAlign: TextAlign.center),
        ],
        if (isLeader) ...[
          const SizedBox(height: 16),
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              title: Text(context.l10n.joinCode),
              subtitle: Text(
                group.joinCode,
                style: textTheme.headlineMedium?.copyWith(letterSpacing: 4),
              ),
              trailing: IconButton(
                tooltip: context.l10n.copyCode,
                icon: const Icon(Icons.copy_rounded),
                onPressed: () => _copy(context, group.joinCode),
              ),
            ),
          ),
        ],
        const SizedBox(height: 24),
        Text(
          context.l10n.hajjiCount(
            state.members.length,
            AppConstants.maxGroupMembers,
          ),
          style: textTheme.bodyLarge,
        ),
        const SizedBox(height: 8),
        for (final member in state.members)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.person_rounded),
            title: Text(member.name),
            trailing: isLeader
                ? IconButton(
                    tooltip: context.l10n.removeMember,
                    icon: const Icon(Icons.person_remove_rounded),
                    onPressed: () => _confirm(
                      context,
                      title: context.l10n.removeTitle(member.name),
                      body: context.l10n.removeBody,
                      action: context.l10n.removeMember,
                      event: MemberRemoveRequested(
                        leader: state.user!,
                        memberId: member.id,
                      ),
                    ),
                  )
                : null,
          ),
        if (!isLeader) ...[
          const SizedBox(height: 24),
          BaseButton(
            label: context.l10n.leaveGroup,
            isPrimary: false,
            onPressed: () => _confirm(
              context,
              title: context.l10n.leaveTitle,
              body: context.l10n.leaveBody,
              action: context.l10n.leaveGroup,
              event: GroupLeaveRequested(state.user!),
            ),
          ),
        ],
      ],
    );
  }
}
