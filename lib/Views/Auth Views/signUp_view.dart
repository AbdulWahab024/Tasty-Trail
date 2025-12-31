import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Utils/widgets/custom_form_field.dart';
import 'package:tasty_trail/Utils/widgets/large_button.dart';
import 'package:tasty_trail/Utils/widgets/google_button.dart';
class SignupView extends StatelessWidget {
  const SignupView({super.key});

  @override
  Widget build(BuildContext context) {
    final usernameController = TextEditingController();
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, AppColors.secondaryColorLT],
          begin: AlignmentGeometry.topRight,
          end: Alignment.bottomLeft
        )
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: EdgeInsets.all(30),
                        margin: EdgeInsets.all(20),
                        width: double.infinity.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Theme.of(context).brightness == Brightness.light?
                          AppColors.cardColorLT : AppColors.cardColorDT,
                        ),
                        child: Column(
                          children: [
                            Container(
                              width: 70.w, height: 40.h,
                              decoration: BoxDecoration(
                                color: Theme.of(context).brightness == Brightness.light?
                                AppColors.accentColorLT : AppColors.accentColorDT,
                                borderRadius: BorderRadius.circular(20)
                              ),
                              child: Center(child: Image.asset("assets/images/forkandknife.png", width: 30.w, height: 30.h,)),
                            ),
                            SizedBox(height: 5.h,),
                            Text("Join Tasty Trail", style: TextStyle(
                              fontSize: 24,
                              fontFamily: GoogleFonts.poppins().fontFamily,
                              color: Theme.of(context).brightness == Brightness.light?
                              AppColors.primaryColorLT : AppColors.primaryColorLT,
                              fontWeight: FontWeight.bold
                            ),),
                            SizedBox(height: 5.h,),
                            Text("Create your account", style: TextStyle(
                              fontSize: 16,
                              fontFamily: GoogleFonts.poppins().fontFamily,
                              color: Theme.of(context).brightness == Brightness.light?
                              AppColors.textPrimaryColorLT : AppColors.textPrimaryColorDT,
                            ),),
                            SizedBox(height: 15.h,),
                            CustomFormField.customTextFormField(
                              context,
                                hintText: "Full Name",
                                controller: usernameController,
                                icon: Icons.person,
                                hidePassword: false,
                            ),
                            SizedBox(height: 15.h,),
                            CustomFormField.customTextFormField(context,
                                hintText: "Email Address",
                                controller: emailController,
                                icon: Icons.email,
                                hidePassword: false,
                            ),
                            SizedBox(height: 15.h,),
                            CustomFormField.customTextFormField(context,
                              hintText: "Password",
                              controller: passwordController,
                              icon: Icons.lock,
                              hidePassword: true,
                              suffixIcon: Icons.visibility_off
                            ),
                            SizedBox(height: 15.h,),
                            LargeButton(
                              btnText: "Sign Up",
                              onPressed: () {  },
                            ),
                            SizedBox(height: 20.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Divider(
                                      thickness: 1,
                                  color: Theme.of(context).brightness == Brightness.light?
                                  AppColors.accentColorLT : AppColors.accentColorDT),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 8),
                                  child: Text("Or continue with"),
                                ),
                                Expanded(
                                  child: Divider(
                                    thickness: 1,
                                    color: Theme.of(context).brightness == Brightness.light?
                                    AppColors.accentColorLT : AppColors.accentColorDT,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 10.h,),
                            GoogleButton(btnText: "Google", onPressed: (){}),
                            SizedBox(height: 15.h,),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Already have an account? ", style: TextStyle(
                                    fontSize: 14,
                                    fontFamily: GoogleFonts.poppins().fontFamily,
                                    color: Theme.of(context).brightness == Brightness.light?
                                    AppColors.textPrimaryColorLT : AppColors.textPrimaryColorDT,
                                    fontWeight: FontWeight.bold
                                ),),
                                InkWell(
                                  onTap: (){
                                    Navigator.pushNamed(context, RoutesName.loginView);
                                  },
                                  child: Text("Sign in ", style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: GoogleFonts.poppins().fontFamily,
                                      color: Theme.of(context).brightness == Brightness.light?
                                      AppColors.accentColorLT : AppColors.accentColorDT,
                                      fontWeight: FontWeight.bold
                                  ),),
                                ),
                              ],
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              )
            )
        ),
      ),
    );
  }
}
