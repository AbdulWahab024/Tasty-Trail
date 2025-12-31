
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class CustomSearchBar extends StatefulWidget {
  final TextEditingController searchController;
  const CustomSearchBar({super.key, required this.searchController});

  @override
  State<CustomSearchBar> createState() => _CustomSearchBarState();
}

class _CustomSearchBarState extends State<CustomSearchBar> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 320.w,
      child: TextFormField(
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).brightness == Brightness.light
              ? AppColors.textPrimaryColorLT
              : AppColors.textPrimaryColorDT,
        ),
        cursorColor: Theme.of(context).brightness == Brightness.light?
        AppColors.primaryColorLT:
        AppColors.primaryColorDT,
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.search, color: Theme.of(context).brightness == Brightness.light?
          AppColors.primaryColorLT:
          AppColors.primaryColorDT,),
          hintText: "Search recipes...",
          hintStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Theme.of(context).brightness == Brightness.light
                ? AppColors.textPrimaryColorLT
                : AppColors.textPrimaryColorDT,
          ),
          filled: true,
          fillColor: Theme.of(context).brightness == Brightness.light? AppColors.backgroundColorLT:
              AppColors.backgroundColorDT,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Theme.of(context).brightness == Brightness.light? AppColors.backgroundColorLT:
              AppColors.backgroundColorDT,
              width: 1,
            )
          ),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.light? AppColors.backgroundColorLT:
                AppColors.backgroundColorDT,
                width: 1,
              )
          ),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(20),
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.light? AppColors.backgroundColorLT:
                AppColors.backgroundColorDT,
                width: 1,
              )
          ),
        ),
      ),
    );
  }
}
