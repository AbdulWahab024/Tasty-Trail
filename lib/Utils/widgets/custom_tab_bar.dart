
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tasty_trail/Utils/widgets/category_chip.dart';
class CustomTabBar extends StatelessWidget {
  const CustomTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          CategoryChip(categoryName: "Breakfast", image: "assets/images/breakfast.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Lunch", image: "assets/images/lunch.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Dinner", image: "assets/images/dinner.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Snacks", image: "assets/images/snacks.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Drinks", image: "assets/images/drink.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Desserts", image: "assets/images/desset.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Salads", image: "assets/images/salad.png"),
          SizedBox(width: 10.w,),
          CategoryChip(categoryName: "Vegetarian", image: "assets/images/vegetarian.png"),
        ],
      ),
    );
  }
}
