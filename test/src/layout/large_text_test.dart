import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/login_use_case.dart';
import 'package:hajjmate/src/features/auth/domain/usecases/sign_up_use_case.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_up_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/screens/screen_login.dart';
import 'package:hajjmate/src/features/auth/presentation/screens/screen_sign_up.dart';
import 'package:hajjmate/src/features/home/presentation/shell_destination.dart';
import 'package:hajjmate/src/features/home/presentation/widgets/bottom_nav_bar.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:hajjmate/src/shared/theme/app_theme.dart';
import 'package:mocktail/mocktail.dart';

class MockLogin extends Mock implements LoginUseCase {}

class MockSignUp extends Mock implements SignUpUseCase {}

// A small phone, large system font and the longer Bangla words.
Future<void> pumpLarge(WidgetTester tester, Widget child) async {
  tester.view.physicalSize = const Size(360, 640);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      theme: AppTheme.light,
      locale: const Locale('bn'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, app) => MediaQuery(
        data: MediaQuery.of(
          context,
        ).copyWith(textScaler: const TextScaler.linear(1.6)),
        child: app!,
      ),
      home: child,
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('login fits', (tester) async {
    await pumpLarge(
      tester,
      BlocProvider(
        create: (_) => LoginBloc(MockLogin()),
        child: const ScreenLogin(),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('sign up fits', (tester) async {
    await pumpLarge(
      tester,
      BlocProvider(
        create: (_) => SignUpBloc(MockSignUp()),
        child: const ScreenSignUp(),
      ),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('both bottom bars fit', (tester) async {
    for (final destinations in [
      ShellDestination.leader,
      ShellDestination.hajji,
    ]) {
      await pumpLarge(
        tester,
        Scaffold(
          bottomNavigationBar: BottomNavBar(
            destinations: destinations,
            selectedIndex: 0,
            onSelected: (_) {},
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    }
  });
}
