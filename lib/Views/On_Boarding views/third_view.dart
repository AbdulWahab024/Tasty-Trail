import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Utils/widgets/large_button.dart';

class ThirdView extends StatelessWidget {
  const ThirdView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [Colors.white, AppColors.secondaryColorLT],
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: Column(
          children: [
            Expanded(
              child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 180, height: 180,
                          child: Image.asset("assets/images/third_view .png"),
                        ),
                        SizedBox(height: 5,),
                  Text("Chat with chatbot", style: TextStyle(
                    fontSize: 24,
                    fontFamily: GoogleFonts.poppins().fontFamily,
                    color: Theme.of(context).brightness == Brightness.light?
                    AppColors.primaryColorLT : AppColors.primaryColorDT,
                    fontWeight: FontWeight.bold
                  ),),
                  SizedBox(height: 5,),
                  Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 30.0),
                      child: Text("Get instant recipe suggestions and cooking tips from our AI-powered chatbot!",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 16,
                          fontFamily: GoogleFonts.poppins().fontFamily,
                          color: Theme.of(context).brightness == Brightness.light?
                          AppColors.primaryColorLT : AppColors.primaryColorDT,
                        ),),),
              ])),
            ),
            Padding(padding: EdgeInsets.only(bottom: 30),
              child: LargeButton(btnText: "Get Started", onPressed: (){
                Navigator.pushNamed(context, RoutesName.signUpView);
              }),)
          ],
        ),
      ),
    );
  }
}
