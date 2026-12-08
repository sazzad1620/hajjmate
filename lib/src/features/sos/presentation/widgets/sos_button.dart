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
            _showResult(context, 'SOS sent', 'Your leader has your location.');
          }
          if (state.status == SosStatus.failure) {
            _showResult(
              context,
              'SOS not sent',
              '${state.message} If it is urgent, call your leader.',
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
            label: Text(isSending ? 'Sending...' : 'Ask for help'),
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
        title: const Text('Send SOS?'),
        content: const Text('Your leader will get your location.'),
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
                child: const Text('Send SOS'),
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
                child: const Text('Cancel'),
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
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}
