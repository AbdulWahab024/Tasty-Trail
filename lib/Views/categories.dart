import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/breakfast_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/dessert_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/dinner_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/drinks_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/lunch_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/salads_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/snack_card.dart';
import 'package:tasty_trail/Utils/widgets/categories%20cards/vegetarian_card.dart';

class CategoriesView extends StatelessWidget {
  const CategoriesView({super.key});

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
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Categories",
                  style: TextStyle(
                    fontSize: 22.sp,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    color: Theme.of(context).brightness == Brightness.light
                        ? AppColors.textPrimaryColorLT
                        : AppColors.textPrimaryColorDT,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: (){
                        Navigator.pushNamed(context, RoutesName.breakfastView);
                      },
                        child: BreakfastCard()),   // breakfast card
                    SizedBox(width: 10.h,),
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.lunchView);
                        },
                        child: LunchCard()),   // lunch card
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.dinnerView);
                        },
                        child: DinnerCard()),  // dinner card
                    SizedBox(width: 10.h,),
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.snacksView);
                        },
                        child: SnackCard()),  // snacks card
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.drinksView);
                        },
                        child: DrinksCard()),  // drinks card
                    SizedBox(width: 10.h,),
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.dessertsView);
                        },
                        child: DessertCard())  // desserts card
                  ],
                ),
                SizedBox(height: 10.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.saladsView);
                        },
                        child: SaladsCard()),  // salad card
                    SizedBox(width: 10.w,),
                    InkWell(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.vegetarianView);
                        },
                        child: VegetarianCard()),  // vegetarian card
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
