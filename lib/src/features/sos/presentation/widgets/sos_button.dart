import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/config/di/injection_container.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_bloc.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_event.dart';
import 'package:hajjmate/src/features/sos/presentation/bloc/sos_state.dart';
import 'package:hajjmate/src/shared/theme/app_colors.dart';
import 'package:hajjmate/src/shared/theme/app_typography.dart';

class SosButton extends StatelessWidget {
  static const Size _dialogButtonSize = Size.fromHeight(56);

  const SosButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SosBloc>(),
      child: BlocConsumer<SosBloc, SosState>(
        listener: (context, state) {
          // A dialog stays on screen, so the result cannot be missed.
          if (state.status == SosStatus.sent) {
            _showResult(
              context,
              context.l10n.sosSent,
              context.l10n.leaderHasLocation,
            );
          }
          if (state.status == SosStatus.failure) {
            _showResult(
              context,
              context.l10n.sosNotSent,
              '${state.message?.text(context.l10n)} ${context.l10n.callLeader}',
            );
          }
        },
        builder: (context, state) {
          final isSending = state.status == SosStatus.sending;
          return FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: AppColors.danger,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(88),
              textStyle: Theme.of(context).textTheme.headlineSmall,
            ),
            onPressed: isSending ? null : () => _confirm(context),
            icon: const Icon(Icons.sos_rounded, size: 40),
            label: Text(
              isSending ? context.l10n.sending : context.l10n.askForHelp,
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirm(BuildContext context) async {
    final bloc = context.read<SosBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.sendSosTitle),
        content: Text(context.l10n.leaderWillGetLocation),
        actions: [
          // One column, so both buttons get the same full width.
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              FilledButton(
                onPressed: () => Navigator.pop(dialogContext, true),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.danger,
                  minimumSize: _dialogButtonSize,
                  textStyle: AppTypography.button,
                ),
                child: Text(context.l10n.sendSos),
              ),
              const SizedBox(height: 12),
              OutlinedButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.white,
                  minimumSize: _dialogButtonSize,
                  textStyle: AppTypography.button,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: Text(context.l10n.cancel),
              ),
            ],
          ),
        ],
      ),
    );
    if (confirmed == true) bloc.add(const SosConfirmed());
  }

  void _showResult(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(context.l10n.ok),
          ),
        ],
      ),
    );
  }
}
