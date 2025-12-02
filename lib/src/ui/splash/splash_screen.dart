import 'package:flutter/material.dart';
import 'package:todo/src/core/managers/managers.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text(
          AppStrings.welcomeToApp,
          style: Theme.of(context).textTheme.headlineLarge,
        ),
      ),
    );
  }
}

