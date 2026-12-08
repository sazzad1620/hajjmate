import 'package:hajjmate/src/features/alerts/presentation/bloc/alert_list_event.dart';
import 'package:hajjmate/src/shared/widgets/layouts/load_failure.dart';
import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/alert_summary.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/core/utils/time_formatter.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert.dart';
import 'package:hajjmate/src/features/alerts/domain/entities/alert_type.dart';
import 'package:hajjmate/src/features/alerts/presentation/bloc/alert_list_bloc.dart';
import 'package:hajjmate/src/features/alerts/presentation/bloc/alert_list_state.dart';

class ScreenAlerts extends StatelessWidget {
  const ScreenAlerts({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                context.l10n.alerts,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              const Expanded(child: _Body()),
            ],
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AlertListBloc, AlertListState>(
      builder: (context, state) {
        switch (state.status) {
          case AlertListStatus.loading:
            return const Center(child: CircularProgressIndicator());
          case AlertListStatus.failure:
            return LoadFailure(
              message:
                  state.message?.text(context.l10n) ??
                  context.l10n.alertsLoadFailed,
              onRetry: () =>
                  context.read<AlertListBloc>().add(const AlertListStarted()),
            );
          case AlertListStatus.ready:
            if (state.alerts.isEmpty) {
              return Center(child: Text(context.l10n.noAlertsYet));
            }
            return ListView.separated(
              // Keeps the last tile above the floating bottom bar.
              padding: const EdgeInsets.only(bottom: 96),
              itemCount: state.alerts.length,
              separatorBuilder: (_, _) => const SizedBox(height: 8),
              itemBuilder: (_, index) => _AlertTile(alert: state.alerts[index]),
            );
        }
      },
    );
  }
}

class _AlertTile extends StatelessWidget {
  final Alert alert;

  const _AlertTile({required this.alert});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isSos = alert.type == AlertType.sos;
    final (icon, color) = switch (alert.type) {
      AlertType.enter => (Icons.login_rounded, null),
      AlertType.exit => (Icons.logout_rounded, colors.error),
      AlertType.sos => (Icons.sos_rounded, colors.error),
    };

    return Card(
      margin: EdgeInsets.zero,
      // A light tint keeps the text readable; the border still stands out.
      color: isSos
          ? Color.alphaBlend(colors.error.withValues(alpha: 0.08), Colors.white)
          : null,
      shape: isSos
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: colors.error, width: 1.5),
            )
          : null,
      child: ListTile(
        leading: Icon(icon, color: color),
        title: Text(alert.localizedSummary(context.l10n)),
        subtitle: isSos ? Text(context.l10n.tapToSeeLocation) : null,
        trailing: Text(TimeFormatter.ago(alert.timestamp, context.l10n)),
        onTap: isSos
            ? () => context.push(AppRoutes.sosLocation, extra: alert)
            : null,
      ),
    );
  }
}
