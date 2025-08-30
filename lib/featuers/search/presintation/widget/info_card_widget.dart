import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:test/core/constants/styles.dart';

class InfoCardWidget extends StatelessWidget {
  const InfoCardWidget({super.key, required this.title, required this.value});
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
      elevation: 3,
      child: Container(
        width: 140.h,
        height: 80.w,
        padding: EdgeInsets.all(12.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(value, style: AppTextStyles.bold20),
            SizedBox(height: 5.h),
            Text(title, style: AppTextStyles.regular14),
          ],
        ),
      ),
    );
  }
}
