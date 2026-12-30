import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditField extends StatelessWidget {
  final String hintText;
  final TextEditingController controller;
  final IconData icon;
  final bool isObscureText;
  final bool readOnly;
  const EditField({
    super.key,
    required this.hintText,
    required this.controller,
    required this.icon,
    this.isObscureText = false,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      readOnly: readOnly,
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,
        label: Text(hintText),
        border: InputBorder.none,
        errorBorder: .none,
        enabledBorder: .none,
        disabledBorder: .none,
        focusedBorder: .none,
        suffixIcon: Icon(icon, size: 16.r),
      ),
      validator: (value) {
        if (value!.isEmpty) {
          return "$hintText is missing!";
        }
        return null;
      },
      obscureText: isObscureText,
    );
  }
}
