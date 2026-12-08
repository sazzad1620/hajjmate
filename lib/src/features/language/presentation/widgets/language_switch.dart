import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_bloc.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_event.dart';
import 'package:hajjmate/src/shared/theme/app_typography.dart';

// A small pill with the chosen language filled in the theme colour.
class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      // Takes only the pill's size, wherever it is placed.
      widthFactor: 1,
      heightFactor: 1,
      // Very large system fonts shrink the pill instead of cutting it off.
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: colors.outline),
            borderRadius: BorderRadius.circular(32),
          ),
          child: const Padding(
            padding: EdgeInsets.all(4),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              // Each language is written in itself, so it can always be found.
              children: [
                _Option(code: 'bn', label: 'বাংলা'),
                _Option(code: 'en', label: 'English'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Option extends StatelessWidget {
  final String code;
  final String label;

  const _Option({required this.code, required this.label});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selected = Localizations.localeOf(context).languageCode == code;

    return Semantics(
      button: true,
      selected: selected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => context.read<LanguageBloc>().add(LanguageChosen(code)),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          constraints: const BoxConstraints(minWidth: 88),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
          decoration: BoxDecoration(
            color: selected ? colors.primary : Colors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              if (selected)
                BoxShadow(
                  color: colors.shadow.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
            ],
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: AppTypography.small.copyWith(
              color: selected ? colors.onPrimary : colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}
