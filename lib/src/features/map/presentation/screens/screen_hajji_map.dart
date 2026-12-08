import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/map/presentation/bloc/own_position_bloc.dart';
import 'package:hajjmate/src/features/map/presentation/bloc/own_position_state.dart';
import 'package:hajjmate/src/features/map/presentation/widgets/group_map.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/geofence_sync_bloc.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/geofence_sync_state.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_list_bloc.dart';
import 'package:hajjmate/src/features/zones/presentation/bloc/zone_list_state.dart';

// The Hajji sees the zones and themself, not where the other Hajjis are.
class ScreenHajjiMap extends StatelessWidget {
  const ScreenHajjiMap({super.key});

  String _summary(
    BuildContext context,
    ZoneListState state,
    GeofenceSyncState alerts,
  ) {
    return switch (state.status) {
      ZoneListStatus.loading => context.l10n.loading,
      ZoneListStatus.failure =>
        state.message?.text(context.l10n) ?? context.l10n.mapLoadFailed,
      ZoneListStatus.ready =>
        state.zones.isEmpty
            ? context.l10n.noZonesYet
            : context.l10n.zonesSummary(
                state.zones.length,
                _alerts(context, alerts),
              ),
    };
  }

  String _alerts(BuildContext context, GeofenceSyncState alerts) {
    return switch (alerts.status) {
      GeofenceSyncStatus.active => context.l10n.alertsOnFor(
        alerts.registeredCount,
      ),
      GeofenceSyncStatus.permissionMissing => context.l10n.alertsOff,
      GeofenceSyncStatus.syncing => context.l10n.alertsStarting,
      GeofenceSyncStatus.failure => context.l10n.alertsFailed,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ZoneListBloc, ZoneListState>(
        builder: (context, state) {
          return Stack(
            children: [
              BlocBuilder<OwnPositionBloc, OwnPositionState>(
                builder: (context, own) => GroupMap(
                  zones: state.zones,
                  ownPosition: own.position,
                  isLoading: state.status == ZoneListStatus.loading,
                ),
              ),
              SafeArea(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: BlocBuilder<GeofenceSyncBloc, GeofenceSyncState>(
                          builder: (context, alerts) => Text(
                            _summary(context, state, alerts),
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                      ),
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
