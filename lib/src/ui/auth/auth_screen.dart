import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo/src/core/utils/utils.dart';
import 'package:todo/src/ui/auth/bloc/authentication_bloc.dart';
import 'package:todo/src/ui/auth/cubit/auth_mode_cubit.dart';
import 'package:todo/src/ui/auth/widgets/sign_in_section.dart';
import 'package:todo/src/ui/auth/widgets/sign_up_section.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthenticationBloc, AuthenticationState>(
      listenWhen: (previous, current) => current is AuthenticationError,
      listener: (context, state) {
        if (state is AuthenticationError) {
          Utils.showSnackBar(context: context, message: state.message);
        }
      },
      child: BlocProvider(
        create: (_) => AuthModeCubit(),
        child: Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: BlocBuilder<AuthModeCubit, AuthMode>(
                builder: (context, mode) {
                  return AnimatedCrossFade(
                    duration: const Duration(milliseconds: 350),
                    crossFadeState:
                        mode == AuthMode.signIn
                            ? CrossFadeState.showFirst
                            : CrossFadeState.showSecond,
                    firstChild: const SignInSection(),
                    secondChild: const SignUpSection(),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
