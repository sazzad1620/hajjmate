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
      appBar: AppBar(title: const Text('Group')),
      body: SafeArea(
        child: BlocBuilder<GroupBloc, GroupState>(
          builder: (context, state) {
            return switch (state.status) {
              GroupStatus.loading => const Center(
                child: CircularProgressIndicator(),
              ),
              GroupStatus.failure => Center(
                child: Text(state.message ?? 'Could not load your group.'),
              ),
              GroupStatus.noGroup => GroupForm(user: state.user!),
              GroupStatus.ready => GroupDetails(state: state),
            };
          },
        ),
      ),
    );
  }
}
