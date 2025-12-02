import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/managers/string_manager.dart';
import 'package:todo/src/core/utils/validators.dart';
import 'package:todo/src/ui/auth/bloc/authentication_bloc.dart';
import 'package:todo/src/ui/auth/cubit/auth_mode_cubit.dart';

class SignUpSection extends StatefulWidget {
  const SignUpSection({super.key});

  @override
  State<SignUpSection> createState() => _SignUpSectionState();
}

class _SignUpSectionState extends State<SignUpSection> {
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    super.dispose();

    _emailController.dispose();
    _passwordController.dispose();
  }

  void _signUp() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthenticationBloc>().add(
        SignUpWithEmailPassword(
          email: _emailController.text.trim(),
          password: _passwordController.text.trim(),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(AppStrings.signUp, style: theme.textTheme.displaySmall),
          const SizedBox(height: 50),
          TextFormField(
            controller: _emailController,
            validator: Validators.validateEmail,
            decoration: const InputDecoration(hintText: AppStrings.email),
          ),
          const SizedBox(height: 15),
          TextFormField(
            controller: _passwordController,
            validator: Validators.validatePassword,
            decoration: const InputDecoration(hintText: AppStrings.password),
          ),
          const SizedBox(height: 20),
          BlocBuilder<AuthenticationBloc, AuthenticationState>(
            buildWhen: (p, c) => p is AuthLoading || c is AuthLoading,
            builder: (context, state) {
              return ElevatedButton(
                onPressed: _signUp,
                child:
                    state is AuthLoading
                        ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator())
                        : const Text(AppStrings.register),
              );
            },
          ),
          const SizedBox(height: 10),
          TextButton(
            onPressed: () => context.read<AuthModeCubit>().setSignIn(),
            child: const Text(AppStrings.alreadyHaveAccount),
          ),
        ],
      ),
    );
  }
}
