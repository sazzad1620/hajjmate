import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/di/injection_container.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_event.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_out_state.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class SignOutButton extends StatelessWidget {
  const SignOutButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SignOutBloc>(),
      child: BlocConsumer<SignOutBloc, SignOutState>(
        listener: (context, state) {
          if (state is SignOutSuccess) context.go(AppRoutes.login);
          if (state is SignOutFailure) {
            showAppToast(context, state.message.text(context.l10n));
          }
        },
        builder: (context, state) {
          return BaseButton(
            label: context.l10n.signOut,
            isPrimary: false,
            onPressed: () => _confirm(context),
            isLoading: state is SignOutSubmitting,
          );
        },
      ),
    );
  }

  Future<void> _confirm(BuildContext context) async {
    final bloc = context.read<SignOutBloc>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.signOutTitle),
        content: Text(context.l10n.signOutBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(context.l10n.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(context.l10n.signOut),
          ),
        ],
      ),
    );
    if (confirmed == true) bloc.add(const SignOutRequested());
  }
}
