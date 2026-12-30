import 'package:bongocart/core/common/widgets/loader.dart';
import 'package:bongocart/core/utils/show_snackbar.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/auth/presentation/pages/login_page.dart';
import 'package:bongocart/feature/auth/presentation/widgets/auth_button.dart';
import 'package:bongocart/feature/auth/presentation/widgets/auth_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => SignUpPage());
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final emController = TextEditingController();
  final fnController = TextEditingController();
  final lnController = TextEditingController();
  final pwdController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emController.dispose();
    pwdController.dispose();
    fnController.dispose();
    lnController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is AuthError) {
            showSnackbar(state.message);
          }
        },
        builder: (context, state) {
          if (state is AuthLoading) {
            return const Loader();
          }
          return Form(
            key: formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 15.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: 120.h),
                  Text(
                    "Sign Up",
                    style: TextStyle(
                      fontSize: 50.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  AuthField(hintText: "First Name", controller: fnController),
                  SizedBox(height: 15.h),
                  AuthField(hintText: "Last Name", controller: lnController),
                  SizedBox(height: 15.h),
                  AuthField(hintText: "Email", controller: emController),
                  SizedBox(height: 15.h),
                  AuthField(
                    hintText: "Password",
                    controller: pwdController,
                    isObscureText: true,
                  ),
                  SizedBox(height: 20.h),
                  AuthButton(
                    buttonText: "Sign Up",
                    onPressed: () {
                      if (formKey.currentState!.validate()) {
                        context.read<AuthBloc>().add(
                          RegisterRequestEvent(
                            firstName: fnController.text,
                            lastName: lnController.text,
                            email: emController.text,
                            password: pwdController.text,
                          ),
                        );
                      }
                    },
                  ),
                  SizedBox(height: 20.h),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(context, LoginPage.route());
                    },
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: Theme.of(context).textTheme.titleMedium,
                        children: [
                          TextSpan(
                            text: 'Sign In',
                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(
                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
