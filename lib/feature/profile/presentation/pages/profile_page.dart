import 'package:bongocart/core/utils/image_viewer.dart';
import 'package:bongocart/feature/profile/presentation/pages/edit_address.dart';
import 'package:bongocart/feature/profile/presentation/pages/edit_profile.dart';
import 'package:bongocart/feature/profile/presentation/pages/settings_page.dart';
import 'package:bongocart/feature/profile/presentation/pages/support_page.dart';
import 'package:bongocart/feature/profile/presentation/widgets/profile_skeleton.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.r),
        child: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return ProfileSkeleton();
            } else if (state is Authenticated) {
              final user = state.user;
              return SingleChildScrollView(
                child: Column(
                  spacing: 10,
                  children: [
                    Container(
                      height: 200.h,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: BorderRadius.circular(20.r),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            height: 90.h,
                            width: 100.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(50.r),
                              border: Border.all(
                                color: colorScheme.onPrimary,
                                width: 2,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(50.r),
                              child: ImageViewer(imageUrl: user.avatarUrl),
                            ),
                          ),
                          Text(
                            "${user.firstName} ${user.lastName}",
                            style: TextStyle(
                              fontSize: 22.sp,
                              color: colorScheme.onPrimary,
                              fontWeight: FontWeight(500),
                            ),
                          ),
                          Text(
                            user.email,
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: colorScheme.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(context, EditProfile.route(user));
                        },
                        leading: Icon(Icons.person_2_outlined),
                        title: Text("Edit Profile"),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16.r),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(context, EditAddress.route(user));
                        },
                        leading: Icon(Icons.location_on_outlined),
                        title: Text("Address Management"),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16.r),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(context, SupportPage.route());
                        },
                        leading: Icon(Icons.support_agent_outlined),
                        title: Text("Help & Support"),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16.r),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        onTap: () {
                          Navigator.push(context, SettingsPage.route());
                        },
                        leading: Icon(Icons.settings_outlined),
                        title: Text("Setting"),
                        trailing: Icon(Icons.arrow_forward_ios, size: 16.r),
                      ),
                    ),
                    Card(
                      child: ListTile(
                        onTap: () {
                          context.read<AuthBloc>().add(LogoutRequestEvent());
                        },
                        leading: Icon(
                          Icons.logout_outlined,
                          color: colorScheme.error,
                          size: 16.r,
                        ),
                        title: Text(
                          "Log out",
                          style: TextStyle(
                            color: colorScheme.error,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            }
            return ProfileSkeleton();
          },
        ),
      ),
    );
  }
}
