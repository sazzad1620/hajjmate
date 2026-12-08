import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_state.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/member_action_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_event.dart';
import 'package:hajjmate/src/shared/widgets/layouts/load_failure.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/bloc/group_state.dart';
import 'package:hajjmate/src/features/group/presentation/widgets/group_details.dart';
import 'package:hajjmate/src/features/group/presentation/widgets/group_form.dart';

class ScreenGroup extends StatelessWidget {
  const ScreenGroup({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.group)),
      body: SafeArea(
        child: BlocListener<MemberActionBloc, MemberActionState>(
          listener: (context, state) {
            if (state.status == MemberActionStatus.failure) {
              showAppToast(context, state.message!.text(context.l10n));
            }
          },
          child: BlocBuilder<GroupBloc, GroupState>(
            builder: (context, state) {
              return switch (state.status) {
                GroupStatus.loading => const Center(
                  child: CircularProgressIndicator(),
                ),
                GroupStatus.failure => LoadFailure(
                  message:
                      state.message?.text(context.l10n) ??
                      context.l10n.groupLoadFailed,
                  onRetry: () =>
                      context.read<GroupBloc>().add(const GroupStarted()),
                ),
                GroupStatus.noGroup => GroupForm(user: state.user!),
                GroupStatus.ready => GroupDetails(state: state),
              };
            },
          ),
        ),
      ),
    );
  }
}
