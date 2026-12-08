import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/utils/time_formatter.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_bloc.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_event.dart';
import 'package:hajjmate/src/features/tracking/presentation/bloc/location_sharing_state.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class LocationSharingCard extends StatelessWidget {
  const LocationSharingCard({super.key});

  Future<void> _confirmAndStart(BuildContext context) async {
    final bloc = context.read<LocationSharingBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(context.l10n.shareTitle),
        content: Text(context.l10n.shareBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text(context.l10n.notNow),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text(context.l10n.continueAction),
          ),
        ],
      ),
    );
    if (confirmed == true) bloc.add(const SharingStartRequested());
  }

  String _subtitle(BuildContext context, LocationSharingState state) {
    final seconds = AppConstants.locationUpdateInterval.inSeconds;
    return switch (state.status) {
      SharingStatus.on =>
        state.lastSentAt == null
            ? context.l10n.waitingFirstUpdate
            : context.l10n.lastSent(
                TimeFormatter.clock(state.lastSentAt!),
                seconds,
              ),
      SharingStatus.starting => context.l10n.starting,
      _ => context.l10n.leaderCannotSee,
    };
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<LocationSharingBloc, LocationSharingState>(
      listenWhen: (previous, current) =>
          current.status == SharingStatus.failure &&
          previous.status != SharingStatus.failure,
      listener: (context, state) {
        if (state.message != null) {
          showAppToast(context, state.message!.text(context.l10n));
        }
      },
      builder: (context, state) {
        final isOn = state.status == SharingStatus.on;

        return Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.l10n.locationSharing,
                        style: textTheme.headlineSmall,
                      ),
                    ),
                    Text(
                      isOn ? context.l10n.on : context.l10n.off,
                      style: textTheme.bodyLarge?.copyWith(
                        color: isOn ? colors.primary : colors.onSurfaceVariant,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  _subtitle(context, state),
                  style: textTheme.bodyLarge?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 20),
                if (isOn)
                  BaseButton(
                    label: context.l10n.stopSharing,
                    isPrimary: false,
                    onPressed: () => context.read<LocationSharingBloc>().add(
                      const SharingStopRequested(),
                    ),
                  )
                else
                  BaseButton(
                    label: context.l10n.startSharing,
                    isLoading: state.status == SharingStatus.starting,
                    onPressed: () => _confirmAndStart(context),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
