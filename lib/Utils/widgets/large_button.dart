
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class LargeButton extends StatelessWidget {
  final String btnText;
  final VoidCallback onPressed;
  const LargeButton({super.key, required this.btnText, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      height: 50,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20)
          ),
          backgroundColor: Theme.of(context).brightness == Brightness.light?
          AppColors.primaryColorLT : AppColors.primaryColorDT,
          foregroundColor: Colors.white, 
          textStyle: TextStyle(
            fontSize: 14,
            fontFamily: GoogleFonts.poppins().fontFamily,
            fontWeight: FontWeight.bold
          )
        ),
          onPressed: onPressed,
          child: Text(btnText),
      ),
    );
  }
}
