import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_bloc.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_event.dart';

class LanguageSwitch extends StatelessWidget {
  const LanguageSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    // Each language is written in itself, so it can always be found.
    return SegmentedButton<String>(
      segments: const [
        ButtonSegment(value: 'bn', label: Text('বাংলা')),
        ButtonSegment(value: 'en', label: Text('English')),
      ],
      selected: {Localizations.localeOf(context).languageCode},
      onSelectionChanged: (selected) =>
          context.read<LanguageBloc>().add(LanguageChosen(selected.first)),
    );
  }
}
