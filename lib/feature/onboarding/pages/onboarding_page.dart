import 'package:bongocart/core/constant/app_constant.dart';
import 'package:bongocart/core/theme/app_palette.dart';
import 'package:flutter/material.dart';

class Onboardingpage extends StatelessWidget {
  const Onboardingpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppPalette.whiteColor,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Image.asset(AppConstant.appLogo)],
      ),
    );
  }
}
