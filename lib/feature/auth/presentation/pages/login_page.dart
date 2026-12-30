import 'package:bongocart/core/common/widgets/loader.dart';
import 'package:bongocart/core/utils/show_snackbar.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/auth/presentation/pages/sign_up_page.dart';
import 'package:bongocart/feature/auth/presentation/widgets/auth_button.dart';
import 'package:bongocart/feature/auth/presentation/widgets/auth_field.dart';
import 'package:bongocart/feature/dashboard/presentation/pages/dashboard_page.dart';
import 'package:bongocart/feature/dashboard/presentation/widgets/dashboard.dart';
import 'package:bongocart/feature/main_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => LoginPage());
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.h),
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthError) {
              print(state.message);
              showSnackbar(state.message);
            }
          },
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Loader();
            } else if (state is Authenticated) {
              if (state.user.role == "Admin" || state.user.isAdmin) {
                return DashboardPage();
              }
              return MainScreen(key: MainScreen.stateKey);
            }
            return Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Sign In.",
                    style: TextStyle(
                      fontSize: 50.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  AuthField(hintText: "Email", controller: emailController),
                  SizedBox(height: 15.h),
                  AuthField(
                    hintText: "Password",
                    controller: passwordController,
                    isObscureText: true,
                  ),
                  SizedBox(height: 20.h),
                  AuthButton(
                    buttonText: "Sign In",
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          LoginRequestEvent(
                            email: emailController.text.trim(),
                            password: passwordController.text.trim(),
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, SignUpPage.route());
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: Theme.of(context).textTheme.titleMedium,
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {
                      emailController.text = "sakib@mail.com";
                      passwordController.text = "test1234";
                    },
                    child: Text("login as User"),
                  ),
                  TextButton(
                    onPressed: () {
                      emailController.text = "rakib@mail.com";
                      passwordController.text = "test1234";
                    },
                    child: Text("login as Admin"),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
