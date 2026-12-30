import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SupportPage extends StatelessWidget {
  static route() => MaterialPageRoute(builder: (context) => SupportPage());
  const SupportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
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
                "Help & Support",
                style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight(500)),
              ),
              SizedBox(width: 45.w),
            ],
          ),
          SizedBox(height: 50.h),
          Text(
            "Contact here",
            style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight(500)),
          ),
          Text(
            "+8801873736383",
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight(400)),
          ),
        ],
      ),
    );
  }
}
