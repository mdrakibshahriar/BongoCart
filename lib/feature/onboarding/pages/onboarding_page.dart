import 'package:bongocart/core/constant/app_constant.dart';
import 'package:bongocart/core/theme/app_palette.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/auth/presentation/pages/login_page.dart';
import 'package:bongocart/feature/dashboard/presentation/pages/dashboard_page.dart';
import 'package:bongocart/feature/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Onboardingpage extends StatefulWidget {
  const Onboardingpage({super.key});

  @override
  State<Onboardingpage> createState() => _OnboardingpageState();
}

class _OnboardingpageState extends State<Onboardingpage> {
  bool destination = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          destination = true;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (!destination) {
          return Scaffold(
            body: Center(child: Image.asset("assets/images/app_logo.png")),
          );
        }
        if (state is Authenticated) {
          if (state.user.role == "Admin" || state.user.isAdmin) {
            return DashboardPage();
          }
          return MainScreen(key: MainScreen.stateKey);
        }
        if (state is Unauthenticated || state is AuthError) {
          return const LoginPage();
        }
        return Scaffold(
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset("assets/images/app_logo.jpg"),
                  if (state is AuthCheckFailed) ...[
                    Text("Couldn't verify your save session: ${state.message}"),
                    const SizedBox(height: 14),
                    FilledButton(
                      onPressed: () => context.read<AuthBloc>().add(
                        const CheckAuthStatusEvent(),
                      ),
                      child: const Text("Try again"),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(context, LoginPage.route());
                      },
                      child: const Text("Login"),
                    ),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
