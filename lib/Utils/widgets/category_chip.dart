
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class CategoryChip extends StatelessWidget {
  final String categoryName;
  final String image;
  const CategoryChip({super.key, required this.categoryName, required this.image});

  @override
  Widget build(BuildContext context) {
    return Chip(
      backgroundColor: Theme.of(context).brightness == Brightness.light?
        AppColors.cardColorLT : AppColors.cardColorDT,
      elevation: 20,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
        side: BorderSide(color: Colors.transparent),
      ),
      avatar: Image.asset(image, width: 20.w, height: 20.h,),
        label: Text(categoryName, style: TextStyle(
          fontSize: 12.sp,
          color: Theme.of(context).brightness == Brightness.light?
          AppColors.textPrimaryColorLT : AppColors.textPrimaryColorDT,
          fontFamily: GoogleFonts.poppins().fontFamily,
        ),)
    );
  }
}
