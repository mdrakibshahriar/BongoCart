import 'package:bongocart/core/common/cubits/cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => SettingsPage());
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(10.r),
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
                  "Settings",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontWeight: FontWeight(500),
                  ),
                ),
                SizedBox(width: 45.w),
              ],
            ),
            SizedBox(height: 50.h),
            Card(
              child: BlocBuilder<ThemeCubit, ThemeState>(
                builder: (context, state) {
                  final isDarkMode = state.themeMode == ThemeMode.dark;
                  return ListTile(
                    title: const Text("Theme"),
                    subtitle: Text(
                      state.themeMode == ThemeMode.system
                          ? "System default"
                          : isDarkMode
                          ? "Dark mode"
                          : "Light mode",
                    ),
                    trailing: Switch(
                      value: isDarkMode,
                      onChanged: (isDark) {
                        context.read<ThemeCubit>().setThemeMode(
                          isDark ? ThemeMode.dark : ThemeMode.light,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
