
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class GoogleButton extends StatelessWidget {
  final String btnText;
  final VoidCallback onPressed;
  const GoogleButton({super.key, required this.btnText, required this.onPressed});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 50,
      child: OutlinedButton(
        style: OutlinedButton.styleFrom(
          side: BorderSide(
            color: Theme.of(context).brightness == Brightness.light?
            AppColors.accentColorLT : AppColors.accentColorDT,
          ),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
            ),
            backgroundColor: Theme.of(context).brightness == Brightness.light?
            AppColors.backgroundColorLT : AppColors.backgroundColorDT,
            foregroundColor: Colors.white,
            textStyle: TextStyle(
                fontSize: 14,
                fontFamily: GoogleFonts.poppins().fontFamily,
                fontWeight: FontWeight.bold
            )
        ),
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Image.asset("assets/images/google.png", width: 20.w, height: 20.w,),
            ),
            SizedBox(width: 20.w,),
            Text("Google", style: TextStyle(
                fontSize: 14,
                fontFamily: GoogleFonts.poppins().fontFamily,
                color: Theme.of(context).brightness == Brightness.light?
                AppColors.textPrimaryColorLT : AppColors.textPrimaryColorDT,
                fontWeight: FontWeight.bold
            ),),
          ],
        ),
      ),
    );
  }
}
