import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/features/language/presentation/widgets/language_switch.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/utils/validators.dart';
import 'package:hajjmate/src/features/auth/domain/entities/login_params.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_event.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/login_state.dart';
import 'package:hajjmate/src/features/auth/presentation/widgets/auth_switch_link.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/inputfields/base_input.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class ScreenLogin extends StatefulWidget {
  const ScreenLogin({super.key});

  @override
  State<ScreenLogin> createState() => _ScreenLoginState();
}

class _ScreenLoginState extends State<ScreenLogin> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<LoginBloc>().add(
      LoginSubmitted(
        LoginParams(
          email: _emailController.text.trim(),
          password: _passwordController.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<LoginBloc, LoginState>(
          listener: (context, state) {
            if (state is LoginSuccess) {
              context.go(AppRoutes.homeFor(state.user.role));
            }
            if (state is LoginFailure) {
              showAppToast(context, state.message.text(context.l10n));
            }
          },
          builder: (context, state) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Align(
                      alignment: Alignment.centerRight,
                      child: LanguageSwitch(),
                    ),
                    const SizedBox(height: 16),
                    Text(AppConstants.appName, style: textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    Text(
                      context.l10n.signInToContinue,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 32),
                    BaseInput(
                      label: context.l10n.email,
                      controller: _emailController,
                      validator: Validators.email.localized(context.l10n),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    BaseInput(
                      label: context.l10n.password,
                      controller: _passwordController,
                      validator: Validators.password.localized(context.l10n),
                      textInputAction: TextInputAction.done,
                      isPassword: true,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(
                        onPressed: () => context.push(AppRoutes.forgotPassword),
                        child: Text(context.l10n.forgotPassword),
                      ),
                    ),
                    const SizedBox(height: 8),
                    BaseButton(
                      label: context.l10n.signIn,
                      onPressed: _submit,
                      isLoading: state is LoginSubmitting,
                    ),
                    const SizedBox(height: 16),
                    AuthSwitchLink(
                      message: context.l10n.noAccount,
                      actionLabel: context.l10n.signUp,
                      onTap: () => context.push(AppRoutes.signUp),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
