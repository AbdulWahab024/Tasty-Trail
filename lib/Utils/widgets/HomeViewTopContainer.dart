
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/widgets/custom_search_bar.dart';
class HomeViewTopContainer extends StatelessWidget {
  final String userName;
  const HomeViewTopContainer({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    final searchController = TextEditingController();
    return Container(
      width: 400.w,
        padding: EdgeInsets.symmetric(
          horizontal: 20.w, vertical: 20.h,
        ),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.light?
          AppColors.primaryColorLT : AppColors.primaryColorDT,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20.r),
            topRight: Radius.circular(0.r),
            bottomRight: Radius.circular(20.r),
            bottomLeft: Radius.circular(20.r),
          ),
        ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Hello, ${userName}", style: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                fontSize: 16.sp,
                color: Colors.white,
              ),),
              CircleAvatar(
                child: Icon(Icons.person),
                backgroundColor: Theme.of(context).brightness == Brightness.light?
                AppColors.secondaryColorLT : AppColors.secondaryColorDT,
              )
            ],
          ),
          Row(
            children: [
              Text("Enjoy Daily New Recipes", style: TextStyle(
                fontFamily: GoogleFonts.poppins().fontFamily,
                fontSize: 16.sp,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),),
            ],
          ),
          SizedBox(height: 20.h,),
          CustomSearchBar(searchController: searchController),
        ],
      ),
    );
  }
}
