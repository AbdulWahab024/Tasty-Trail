
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Utils/widgets/HomeViewTopContainer.dart';
import 'package:tasty_trail/Utils/widgets/custom_tab_bar.dart';
import 'package:tasty_trail/Utils/widgets/home_view_card.dart';
class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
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
          body: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                HomeViewTopContainer(
                  userName: "Abdul Wahab",
                ),  // Top Container
                SizedBox(height: 16.h,),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Categories",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: Theme.of(context).brightness == Brightness.light
                              ? AppColors.textPrimaryColorLT
                              : AppColors.textPrimaryColorDT,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      GestureDetector(
                        onTap: (){
                          Navigator.pushNamed(context, RoutesName.categoryView);
                        },
                        child: Text(
                          "View all >",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontFamily: GoogleFonts.poppins().fontFamily,
                            color: Theme.of(context).brightness == Brightness.light
                                ? AppColors.primaryColorLT
                                : AppColors.primaryColorDT,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),   // categories indication text
                SizedBox(height: 10.h,),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CustomTabBar(),
                ), // tab bar
                SizedBox(height: 10.h,),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Popular Recipes",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: Theme.of(context).brightness == Brightness.light
                              ? AppColors.textPrimaryColorLT
                              : AppColors.textPrimaryColorDT,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        "View all >",
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: Theme.of(context).brightness == Brightness.light
                              ? AppColors.primaryColorLT
                              : AppColors.primaryColorDT,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),  // popular recipes text
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      itemCount: 20,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (context, index){
                        return HomeViewCard(
                          image: "",
                          title: "",
                        );
                      }
                  )
                ),  // grid view
              ],
            ),
          ),
        ),
      ),
    );
  }
}
