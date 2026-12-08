import 'package:flutter/material.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';

// Says what went wrong and lets the user try again.
class LoadFailure extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const LoadFailure({super.key, required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 16),
            BaseButton(label: context.l10n.retry, onPressed: onRetry),
          ],
        ),
      ),
    );
  }
}
