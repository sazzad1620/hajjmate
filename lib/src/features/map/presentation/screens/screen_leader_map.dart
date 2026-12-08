import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/group/presentation/widgets/no_group_card.dart';
import 'package:hajjmate/src/features/map/presentation/bloc/group_map_bloc.dart';
import 'package:hajjmate/src/features/map/presentation/bloc/group_map_state.dart';
import 'package:hajjmate/src/features/map/presentation/widgets/group_map.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_list_bloc.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_list_state.dart';

class ScreenLeaderMap extends StatelessWidget {
  const ScreenLeaderMap({super.key});

  String _summary(BuildContext context, GroupMapState state) {
    return switch (state.status) {
      MapStatus.loading => context.l10n.loading,
      MapStatus.failure =>
        state.message?.text(context.l10n) ?? context.l10n.mapLoadFailed,
      MapStatus.ready =>
        state.members.isEmpty
            ? context.l10n.noOneSharing
            : context.l10n.sharingCount(state.members.length),
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<GroupMapBloc, GroupMapState>(
        builder: (context, state) {
          return Stack(
            children: [
              BlocBuilder<ZoneListBloc, ZoneListState>(
                builder: (context, zoneState) => GroupMap(
                  members: state.members,
                  zones: zoneState.zones,
                  isLoading:
                      state.status == MapStatus.loading ||
                      zoneState.status == ZoneListStatus.loading,
                ),
              ),
              SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Card(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            child: Text(
                              _summary(context, state),
                              style: Theme.of(context).textTheme.bodyLarge,
                            ),
                          ),
                        ),
                        const NoGroupCard(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
