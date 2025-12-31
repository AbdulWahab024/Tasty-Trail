
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class HomeViewCard extends StatelessWidget {
  final String image;
  final String title;
  const HomeViewCard({super.key, required this.image, required this.title});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w),
          child: Container(
            decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.light?
    AppColors.cardColorLT : AppColors.cardColorDT,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.network(
                  image,
                  fit: BoxFit.cover,
                  height: 120.h,
                  width: double.infinity,
                ),

                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
                  child: Text(
                    title,
                    maxLines: 2,
                    style: TextStyle(
                      fontSize: 14,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: Theme.of(context).brightness == Brightness.light
                          ? AppColors.textPrimaryColorLT
                          : AppColors.textPrimaryColorDT,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 130,
          top: 10,
          child: Container(
            width: 35.w, height: 30.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20.r),
              color: Theme.of(context).brightness == Brightness.light?
                  AppColors.secondaryColorLT: AppColors.secondaryColorDT,
            ),
            child: Icon(Icons.favorite_border_outlined, size: 20,
                color: Theme.of(context).brightness == Brightness.light?
                AppColors.primaryColorLT: AppColors.primaryColorDT,),
          ),
        )
      ],
    );

  }
}
