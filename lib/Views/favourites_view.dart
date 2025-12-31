
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class FavouritesView extends StatelessWidget {
  const FavouritesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: Theme.of(context).brightness == Brightness.light
            ? [Colors.white, AppColors.secondaryColorLT] // light theme
            : [AppColors.backgroundColorDT, AppColors.cardColorDT],
            begin: Alignment.topLeft, end: Alignment.bottomRight
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 50.w, height: 40.h,
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.light?
                          AppColors.primaryColorLT :
                          AppColors.primaryColorDT,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Icon(Icons.favorite,
                      color: Colors.white, size: 30,),
                  ),
                  SizedBox(width: 10.w,),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "My Favorites",
                        style: TextStyle(
                          fontSize: 18.sp,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: Theme.of(context).brightness == Brightness.light
                              ? AppColors.textPrimaryColorLT
                              : AppColors.textPrimaryColorDT,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "0 saved recipes",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: Theme.of(context).brightness == Brightness.light
                              ? AppColors.textPrimaryColorLT
                              : AppColors.textPrimaryColorDT,
                        ),
                      ),
                    ],
                  )
                ],
              ),
              SizedBox(height: 100.h,),
              CircleAvatar(
                backgroundColor: Theme.of(context).brightness == Brightness.light?
                AppColors.secondaryColorLT : AppColors.secondaryColorDT,
                radius: 50.r,
                child: Icon(Icons.favorite_border_outlined, size: 50,
                  color: Theme.of(context).brightness == Brightness.light?
                  AppColors.primaryColorLT : AppColors.primaryColorDT,
                ),
              ),
              SizedBox(height: 10.h,),
              Text(
                "No favorites yet \nStart adding your favorite recipes to see them here!",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontFamily: GoogleFonts.poppins().fontFamily,
                  color: Theme.of(context).brightness == Brightness.light
                      ? AppColors.textPrimaryColorLT
                      : AppColors.textPrimaryColorDT,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
