import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';

class CustomFormField {
  static customTextFormField(
      BuildContext context,
      {
        IconData? suffixIcon,
        required String hintText,
        required TextEditingController controller,
        required IconData icon,
        String? Function(String?)? validator,
        required bool hidePassword,
      }) {
    return SizedBox(
      width: 320.w,
      child: TextFormField(
        controller: controller,
        validator: validator,
        obscureText: hidePassword,
        cursorColor: Theme.of(context).brightness == Brightness.light
            ? AppColors.primaryColorLT
            : AppColors.primaryColorDT,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: Theme.of(context).brightness == Brightness.light
              ? AppColors.textPrimaryColorLT
              : AppColors.textPrimaryColorDT,
        ),
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
          isDense: true,
          errorStyle: TextStyle(height: 0.8),
          hintText: hintText,
          hintStyle: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w400,
            color: Theme.of(context).brightness == Brightness.light
                ? AppColors.textPrimaryColorLT
                : AppColors.textPrimaryColorDT,
          ),
          prefixIcon: Icon(
            icon,
            size: 24,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.accentColorDT
                : AppColors.accentColorLT,
          ),
          suffixIcon: Icon(
              suffixIcon,
            size: 24,
            color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.accentColorDT
                : AppColors.accentColorLT,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Theme.of(context).brightness == Brightness.light
                  ? AppColors.borderColorLT
                  : AppColors.borderColorDT,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Theme.of(context).brightness == Brightness.light
                  ? AppColors.primaryColorLT
                  : AppColors.primaryColorDT,
            ),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Theme.of(context).brightness == Brightness.light
                  ? AppColors.errorColorLT
                  : AppColors.errorColorDT,
            ),
          ),
          disabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20),
            borderSide: BorderSide(
              color: Theme.of(context).brightness == Brightness.light
                  ? AppColors.textSecondaryColorLT
                  : AppColors.textSecondaryColorDT,
            ),
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(4)),
        ),
      ),
    );
  }
}