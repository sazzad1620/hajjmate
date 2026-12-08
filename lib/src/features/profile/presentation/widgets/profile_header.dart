import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hajjmate/src/config/di/injection_container.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/auth/domain/entities/user.dart';
import 'package:hajjmate/src/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:hajjmate/src/features/profile/presentation/bloc/profile_event.dart';

// Who is signed in on this phone: name and role.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocProvider(
      create: (_) => getIt<ProfileBloc>()..add(const ProfileStarted()),
      child: BlocBuilder<ProfileBloc, User?>(
        builder: (context, user) {
          if (user == null) return const SizedBox.shrink();
          return Column(
            children: [
              const CircleAvatar(
                radius: 36,
                child: Icon(Icons.person_rounded, size: 40),
              ),
              const SizedBox(height: 12),
              Text(
                user.name,
                textAlign: TextAlign.center,
                style: textTheme.headlineSmall,
              ),
              Text(switch (user.role) {
                Role.leader => context.l10n.leader,
                Role.hajji => context.l10n.hajji,
              }, style: textTheme.titleMedium),
            ],
          );
        },
      ),
    );
  }
}
