import 'package:bongocart/core/utils/image_viewer.dart';
import 'package:bongocart/feature/auth/domain/entities/user_entity.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:bongocart/feature/profile/presentation/widgets/edit_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfile extends StatefulWidget {
  static route(UserEntity user) =>
      MaterialPageRoute(builder: (context) => EditProfile(user: user));
  final UserEntity user;
  EditProfile({super.key, required this.user});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  late final TextEditingController fnController;

  late final TextEditingController lnController;

  late final TextEditingController emController;

  late final TextEditingController phController;

  late final TextEditingController adController;
  late final TextEditingController gnController;

  @override
  void initState() {
    super.initState();
    fnController = TextEditingController(text: widget.user.firstName);
    lnController = TextEditingController(text: widget.user.lastName);
    emController = TextEditingController(text: widget.user.email);
    phController = TextEditingController(text: widget.user.phone.toString());
    adController = TextEditingController(text: widget.user.address);
    gnController = TextEditingController(text: widget.user.gender);
  }

  @override
  void dispose() {
    fnController.dispose();
    lnController.dispose();
    emController.dispose();
    phController.dispose();
    adController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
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
                    icon: Icon(Icons.arrow_back_ios_new, size: 16.r),
                  ),
                  Text(
                    "Edit Profile",
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight(500),
                    ),
                  ),
                  SizedBox(width: 45.w),
                ],
              ),
              Container(
                height: 200.h,
                width: 360.w,
                decoration: BoxDecoration(
                  //color: Colors.blue,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(30.r),
                    bottomRight: Radius.circular(30.r),
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 90.h,
                          width: 100.w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50.r),
                            color: colorScheme.primary,
                            border: Border.all(
                              color: colorScheme.primary,
                              width: 2,
                            ),
                          ),
                          child: ClipRRect(
                            clipBehavior: Clip.antiAlias,
                            borderRadius: BorderRadius.circular(50.r),
                            child: ImageViewer(imageUrl: widget.user.avatarUrl),
                          ),
                        ),
                        Positioned(
                          bottom: 6.h,
                          right: 6.w,
                          child: Container(
                            height: 16.h,
                            width: 16.w,
                            decoration: BoxDecoration(
                              color: colorScheme.primary,
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Center(
                              child: Icon(
                                Icons.add,
                                color: colorScheme.onPrimary,
                                size: 16.r,
                                weight: 10,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              EditField(
                readOnly: true,
                hintText: "First Name",
                controller: fnController,
                icon: Icons.edit_outlined,
              ),
              EditField(
                readOnly: true,
                hintText: "Last Name",
                controller: lnController,
                icon: Icons.edit_outlined,
              ),
              EditField(
                readOnly: true,
                hintText: "Email",
                controller: emController,
                icon: Icons.edit_attributes,
              ),
              EditField(
                hintText: "Phone",
                controller: phController,
                icon: Icons.phone,
              ),
              EditField(
                hintText: "Gender",
                controller: gnController,
                icon: Icons.edit_outlined,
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
      ),
    );
  }
}
