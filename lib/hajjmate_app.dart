import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/config/di/injection_container.dart';
import 'package:hajjmate/src/config/router/app_router.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_bloc.dart';
import 'package:hajjmate/src/features/language/presentation/bloc/language_event.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:hajjmate/src/shared/theme/app_theme.dart';

class HajjMateApp extends StatefulWidget {
  const HajjMateApp({super.key});

  @override
  State<HajjMateApp> createState() => _HajjMateAppState();
}

class _HajjMateAppState extends State<HajjMateApp> {
  // Kept here so that changing the language does not restart navigation.
  final _router = createAppRouter();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LanguageBloc>()..add(const LanguageStarted()),
      child: BlocBuilder<LanguageBloc, Locale?>(
        builder: (context, locale) => MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: AppConstants.appName,
          theme: AppTheme.light,
          locale: locale,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          // English first: it is the fallback for other phone languages.
          supportedLocales: const [Locale('en'), Locale('bn')],
          routerConfig: _router,
        ),
      ),
    );
  }
}
