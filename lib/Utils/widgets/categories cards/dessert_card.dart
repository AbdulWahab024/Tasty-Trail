
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class DessertCard extends StatelessWidget {
  const DessertCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        width: 150, height: 100.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [AppColors.dessertsColor1, AppColors.dessertsColor2],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20.r),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/images/desset.png", width: 30.w, height: 30.h,),
            Text(
              "Desserts",
              style: TextStyle(
                fontSize: 18.sp,
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
