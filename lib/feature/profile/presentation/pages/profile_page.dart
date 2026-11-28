import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.r),
        child: Column(
          children: [
            CustomButton(
              onTap: () {
                context.read<AuthBloc>().add(LogoutRequestEvent());
              },
              buttonColor: Colors.blue,
              buttonText: "Log Out",
              textColor: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
