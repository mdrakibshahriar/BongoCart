import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:skeletonizer/skeletonizer.dart';

class ProfileSkeleton extends StatelessWidget {
  const ProfileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: true,
      effect: ShimmerEffect(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
      ),
      child: Column(
        children: [
          Card(
            child: Container(
              height: 200.h,
              width: 360.w,
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.asset("assets/images/app_logo.jpg"),
            ),
          ),
          for (var i = 0; i < 5; i++)
            Card(
              child: ListTile(
                title: Text("i.toString() and also title"),
                subtitle: const Text('Subtitle here'),
              ),
            ),
        ],
      ),
    );
  }
}
