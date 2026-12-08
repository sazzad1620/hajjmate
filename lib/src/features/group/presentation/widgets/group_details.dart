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
          ),
      ],
    );
  }
}
