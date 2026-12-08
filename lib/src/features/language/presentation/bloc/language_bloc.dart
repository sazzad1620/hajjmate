import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/features/language/domain/repositories/language_repository.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_event.dart';

// The state is the app's language: English until the user chooses another.
class LanguageBloc extends Bloc<LanguageEvent, Locale> {
  final LanguageRepository _repository;

  LanguageBloc(this._repository) : super(const Locale('en')) {
    on<LanguageStarted>((event, emit) async {
      final code = await _repository.load();
      if (code != null) emit(Locale(code));
    });
    on<LanguageChosen>((event, emit) async {
      emit(Locale(event.languageCode));
      await _repository.save(event.languageCode);
    });
  }
}
