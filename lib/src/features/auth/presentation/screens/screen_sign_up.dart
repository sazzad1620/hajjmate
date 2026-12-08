import 'package:hajjmate/src/l10n/app_message_text.dart';
import 'package:hajjmate/src/features/language/presentation/widgets/language_switch.dart';
import 'package:hajjmate/src/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:hajjmate/src/config/router/app_routes.dart';
import 'package:hajjmate/src/core/constants/app_constants.dart';
import 'package:hajjmate/src/core/utils/validators.dart';
import 'package:hajjmate/src/features/auth/domain/entities/role.dart';
import 'package:hajjmate/src/features/auth/domain/entities/sign_up_params.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_up_bloc.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_up_event.dart';
import 'package:hajjmate/src/features/auth/presentation/bloc/sign_up_state.dart';
import 'package:hajjmate/src/features/auth/presentation/widgets/auth_switch_link.dart';
import 'package:hajjmate/src/shared/widgets/buttons/base_button.dart';
import 'package:hajjmate/src/shared/widgets/inputfields/base_input.dart';
import 'package:hajjmate/src/shared/widgets/toast/app_toast.dart';

class ScreenSignUp extends StatefulWidget {
  const ScreenSignUp({super.key});

  @override
  State<ScreenSignUp> createState() => _ScreenSignUpState();
}

class _ScreenSignUpState extends State<ScreenSignUp> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  Role? _submittingRole;

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _submit(Role role) {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    _submittingRole = role;
    context.read<SignUpBloc>().add(
      SignUpSubmitted(
        SignUpParams(
          name: _nameController.text.trim(),
          phone: _phoneController.text.trim(),
          email: _emailController.text.trim(),
          password: _passwordController.text,
          role: role,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: SafeArea(
        child: BlocConsumer<SignUpBloc, SignUpState>(
          listener: (context, state) {
            if (state is SignUpSuccess) {
              context.go(AppRoutes.homeFor(state.user.role));
            }
            if (state is SignUpFailure) {
              showAppToast(context, state.message.text(context.l10n));
            }
          },
          builder: (context, state) {
            final isSubmitting = state is SignUpSubmitting;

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
                      context.l10n.createAccount,
                      style: textTheme.bodyLarge,
                    ),
                    const SizedBox(height: 32),
                    BaseInput(
                      label: context.l10n.fullName,
                      controller: _nameController,
                      validator: Validators.name.localized(context.l10n),
                    ),
                    const SizedBox(height: 16),
                    BaseInput(
                      label: context.l10n.phoneNumber,
                      controller: _phoneController,
                      validator: Validators.phone.localized(context.l10n),
                      keyboardType: TextInputType.phone,
                    ),
                    const SizedBox(height: 16),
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
                    const SizedBox(height: 32),
                    BaseButton(
                      label: context.l10n.signUpAsHajji,
                      onPressed: isSubmitting
                          ? null
                          : () => _submit(Role.hajji),
                      isLoading: isSubmitting && _submittingRole == Role.hajji,
                    ),
                    const SizedBox(height: 16),
                    BaseButton(
                      label: context.l10n.signUpAsLeader,
                      isPrimary: false,
                      onPressed: isSubmitting
                          ? null
                          : () => _submit(Role.leader),
                      isLoading: isSubmitting && _submittingRole == Role.leader,
                    ),
                    const SizedBox(height: 16),
                    AuthSwitchLink(
                      message: context.l10n.haveAccount,
                      actionLabel: context.l10n.signIn,
                      onTap: () => context.go(AppRoutes.login),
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
