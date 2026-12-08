import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/di/injection_container.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_event.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_state.dart';

// Shows nothing once the user is in a group.
class NoGroupCard extends StatelessWidget {
  const NoGroupCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<GroupBloc>()..add(const GroupStarted()),
      child: BlocBuilder<GroupBloc, GroupState>(
        builder: (context, state) {
          if (state.status != GroupStatus.noGroup) {
            return const SizedBox.shrink();
          }
          final isLeader = state.user?.role == Role.leader;
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: const Icon(Icons.group_add_rounded),
              title: Text(
                isLeader
                    ? context.l10n.createYourGroup
                    : context.l10n.joinYourGroup,
              ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => context.push(AppRoutes.group),
            ),
          );
        },
      ),
    );
  }
}
