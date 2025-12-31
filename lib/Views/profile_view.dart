import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/setting_card.dart';
import 'package:tasty_trail/Utils/widgets/large_button.dart';
import 'package:tasty_trail/Utils/widgets/dark_mode.dart';
class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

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
      child: SafeArea(child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Stack(
              children: [
                Container(
                  width: double.infinity.w, height: 150.h,
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.light?
                    AppColors.primaryColorLT : AppColors.primaryColorDT,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      bottomLeft: Radius.circular(20.r),
                      bottomRight: Radius.circular(20.r),
                    ),
                  ),
                ), // background container
                Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 50.h),
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  width: double.infinity.w, height: 150.h,
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.light?
                    AppColors.cardColorLT : AppColors.cardColorDT,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                      bottomLeft: Radius.circular(20.r),
                      bottomRight: Radius.circular(20.r),
                    ),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: Theme.of(context).brightness == Brightness.light
                                ? AppColors.primaryColorLT
                                : AppColors.primaryColorDT,
                            radius: 25.r,
                            child: Icon(Icons.person),
                          ),
                          SizedBox(width: 10.w,),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Abdul Wahab",
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                  color: Theme.of(context).brightness == Brightness.light
                                      ? AppColors.textPrimaryColorLT
                                      : AppColors.textPrimaryColorDT,
                                ),
                              ),
                              Row(
                                children: [
                                  Icon(Icons.email_outlined, size: 20,
                                    color: Theme.of(context).brightness == Brightness.light
                                        ? AppColors.primaryColorLT
                                        : AppColors.primaryColorDT,),
                                  SizedBox(width: 5.w,),
                                  Text(
                                    "abdulwahab123@gmail.com",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontFamily: GoogleFonts.poppins().fontFamily,
                                      color: Theme.of(context).brightness == Brightness.light
                                          ? AppColors.textPrimaryColorLT
                                          : AppColors.textPrimaryColorDT,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          )
                        ],
                      ),
                      SizedBox(height: 20.h,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                              width: 60.w, height: 50.h,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                gradient: LinearGradient(colors: [AppColors.dessertsColor1, AppColors.dessertsColor2],
                                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                                )
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "20",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontFamily: GoogleFonts.poppins().fontFamily,
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  Text(
                                    "Recipes",
                                    style: TextStyle(
                                      fontSize: 12.sp,
                                      fontFamily: GoogleFonts.poppins().fontFamily,
                                      color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w,),
                          Expanded(
                            child: Container(
                              width: 60.w, height: 50.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  gradient: LinearGradient(colors: [AppColors.breakfastColor1, AppColors.breakfastColor2],
                                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                                )
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "25",
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        fontFamily: GoogleFonts.poppins().fontFamily,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  Text(
                                    "New Recipes",
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        fontFamily: GoogleFonts.poppins().fontFamily,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(width: 10.w,),
                          Expanded(
                            child: Container(
                              width: 60.w, height: 50.h,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(10.r),
                                  gradient: LinearGradient(colors: [AppColors.lunchColor1, AppColors.lunchColor2],
                                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                                )
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    "30",
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        fontFamily: GoogleFonts.poppins().fontFamily,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                  Text(
                                    "Trending",
                                    style: TextStyle(
                                        fontSize: 12.sp,
                                        fontFamily: GoogleFonts.poppins().fontFamily,
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ), // profile container

              ],
            ), // top container
            DarkModeCard(),  // dark mode card
            SettingCard(
                prefixIcon: Icons.favorite,
                cardName: "Favorite Recipes",
                callback: (){},
                postfixIcon: Icons.arrow_forward_ios_rounded),
            SettingCard(
                prefixIcon: Icons.lock,
                cardName: "Privacy & Security",
                callback: (){},
                postfixIcon: Icons.arrow_forward_ios_rounded), // privacy card
            SettingCard(
                prefixIcon: Icons.question_mark,
                cardName: "Help & Support",
                callback: (){},
                postfixIcon: Icons.arrow_forward_ios_rounded), // help and support card
           Spacer(), // spacer
            Padding(
                padding: EdgeInsets.symmetric(
              vertical: 10.h
            ),
                child: LargeButton(btnText: "Logout", onPressed: (){})),  // logout button
          ],
        ),
      )),
    );
  }
}
