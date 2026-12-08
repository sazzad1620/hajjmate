import 'package:equatable/equatable.dart';

abstract class LanguageEvent extends Equatable {
  const LanguageEvent();

  @override
  List<Object?> get props => [];
}

class LanguageStarted extends LanguageEvent {
  const LanguageStarted();
}

class LanguageChosen extends LanguageEvent {
  final String languageCode;

  const LanguageChosen(this.languageCode);

  @override
  List<Object?> get props => [languageCode];
}
