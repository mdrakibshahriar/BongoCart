import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:bongocart/feature/profile/presentation/widgets/edit_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditAddress extends StatefulWidget {
  static route(UserEntity user) =>
      MaterialPageRoute(builder: (context) => EditAddress(user: user));
  const EditAddress({super.key, required this.user});
  final UserEntity user;

  @override
  State<EditAddress> createState() => _EditAddressState();
}

class _EditAddressState extends State<EditAddress> {
  late final TextEditingController ctController;
  late final TextEditingController adController;
  late final TextEditingController pcController;

  @override
  void initState() {
    super.initState();
    ctController = TextEditingController(text: widget.user.city);
    adController = TextEditingController(text: widget.user.address);
    pcController = TextEditingController(text: widget.user.postalCode);
  }

  @override
  void dispose() {
    ctController.dispose();
    adController.dispose();
    pcController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back_ios_new),
                ),
                Text(
                  "Edit Address",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight(500),
                  ),
                ),
                SizedBox(width: 45.w),
              ],
            ),
            EditField(
              hintText: "City",
              controller: ctController,
              icon: Icons.location_city_outlined,
            ),
            EditField(
              hintText: "Address",
              controller: ctController,
              icon: Icons.location_on_outlined,
            ),
            EditField(
              hintText: "Postal Code",
              controller: pcController,
              icon: Icons.local_post_office_outlined,
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CustomButton(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  buttonColor: colorScheme.onPrimary,
                  buttonText: "Discard",
                  textColor: colorScheme.primary,
                  borRad: 30.r,
                  buttonWidth: 160.w,
                ),
                CustomButton(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  buttonColor: colorScheme.primary,
                  buttonText: "Save",
                  textColor: colorScheme.onPrimary,
                  borRad: 30.r,
                  buttonWidth: 160.w,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
