import 'package:hajjmate/src/features/language/presentation/widgets/language_switch.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:hajjmate/src/features/profile/presentation/widgets/profile_header.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/features/auth/presentation/widgets/sign_out_button.dart';
import 'package:hajjmate/src/features/group/presentation/widgets/group_button.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';

class ScreenLeaderMore extends StatelessWidget {
  const ScreenLeaderMore({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const ProfileHeader(),
              const SizedBox(height: 32),
              BaseButton(
                label: context.l10n.checklist,
                onPressed: () => context.push(AppRoutes.checklist),
              ),
              const SizedBox(height: 12),
              const GroupButton(),
              const SizedBox(height: 12),
              const SignOutButton(),
              const SizedBox(height: 24),
              const LanguageSwitch(),
            ],
          ),
        ),
      ),
    );
  }
}
