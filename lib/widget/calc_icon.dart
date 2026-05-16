import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CalcIcons extends StatelessWidget {
  const CalcIcons({super.key, required this.icon, required this.ontap});
  final Icon icon;
  final VoidCallback ontap;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: ontap,
      icon: icon,
      style: IconButton.styleFrom(
        backgroundColor: Colors.deepOrange,
        foregroundColor: Colors.white,
        padding: EdgeInsets.all(16.w),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
