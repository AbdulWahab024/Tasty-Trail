
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Utils/widgets/large_button.dart';
class FirstView extends StatelessWidget {
  const FirstView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
            colors: [Colors.white, AppColors.secondaryColorLT],
          begin: Alignment.topLeft, end: Alignment.bottomRight
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Center(
          child: Column(
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 180, height: 180,
                        child: Image.asset("assets/images/first_view.png"),
                    ),
                    SizedBox(height: 5,),
                    Text("Discover Recipes", style: TextStyle(
                      fontSize: 24,
                      fontFamily: GoogleFonts.poppins().fontFamily,
                      color: Theme.of(context).brightness == Brightness.light?
                      AppColors.primaryColorLT : AppColors.primaryColorDT,
                      fontWeight: FontWeight.bold
                    ),),
                    SizedBox(height: 5,),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Text("Explore thousands of delicious recipes from around the world. Find your next favorite dish!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                        fontSize: 16,
                        fontFamily: GoogleFonts.poppins().fontFamily,
                        color: Theme.of(context).brightness == Brightness.light?
                        AppColors.primaryColorLT : AppColors.primaryColorDT,
                      ),),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 30),
                child: LargeButton(btnText: "Next", onPressed: (){
                  Navigator.pushNamed(context, RoutesName.secondView);
                }),
              )
            ],
          ),

        ),
      ),
    );
  }
}
