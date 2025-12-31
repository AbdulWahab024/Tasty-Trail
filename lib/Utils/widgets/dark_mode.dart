
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class DarkModeCard extends StatelessWidget {
  DarkModeCard({super.key});

  bool value = false;
  @override
  Widget build(BuildContext context) {

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 5.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Theme.of(context).brightness == Brightness.light?
        AppColors.cardColorLT : AppColors.cardColorDT,
        borderRadius: BorderRadius.circular(20.r),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.light_mode_sharp,
                    color: Theme.of(context).brightness == Brightness.light
                      ? AppColors.primaryColorLT
                      : AppColors.primaryColorDT,),
                  SizedBox(width: 10.w,),
                  Text(
                    "Dark Mode",
                    style: TextStyle(
                      fontSize: 14.sp,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: Theme.of(context).brightness == Brightness.light
                          ? AppColors.textPrimaryColorLT
                          : AppColors.textPrimaryColorDT,
                    ),
                  ),
                ],
              ),  // icon and text
              SizedBox(
                height: 25.h,
                child: Transform.scale(
                  scale: 0.8,
                  child: Switch(value: value, onChanged: (newValue){
                    value = newValue;
                  },
                    activeThumbColor: Theme.of(context).brightness == Brightness.light
                        ? AppColors.primaryColorLT
                        : AppColors.primaryColorDT,
                    inactiveThumbColor: Theme.of(context).brightness == Brightness.light
                        ? AppColors.primaryColorLT
                        : AppColors.primaryColorDT,
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
