import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback onTap;
  final Color buttonColor, textColor;
  final String buttonText;
  final double? buttonHeight,
      buttonWidth,
      horizontalPad,
      verticalPad,
      borRad,
      fs;
  final int? fw;
  const CustomButton({
    super.key,
    required this.onTap,
    required this.buttonColor,
    required this.buttonText,
    required this.textColor,
    this.buttonHeight,
    this.buttonWidth,
    this.horizontalPad,
    this.verticalPad,
    this.borRad,
    this.fs,
    this.fw,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: buttonHeight ?? 40.h,
        width: buttonWidth ?? 100.w,
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPad ?? 5.h,
          vertical: verticalPad ?? 3.r,
        ),
        decoration: BoxDecoration(
          color: buttonColor,
          borderRadius: BorderRadius.circular(borRad ?? 10.r),
          border: Border.all(width: 0.5),
        ),
        child: Center(
          child: Text(
            buttonText,
            style: TextStyle(
              color: textColor,
              fontWeight: FontWeight(fw ?? 800),
              fontSize: fs ?? 16.sp,
            ),
          ),
        ),
      ),
    );
  }
}
