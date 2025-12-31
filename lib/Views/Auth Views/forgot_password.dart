import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
import 'package:tasty_trail/Utils/routes/routes_name.dart';
import 'package:tasty_trail/Utils/widgets/custom_form_field.dart';
import 'package:tasty_trail/Utils/widgets/large_button.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    final emailController = TextEditingController();
    final passwordController = TextEditingController();
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.white, AppColors.secondaryColorLT],
          begin: AlignmentGeometry.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height,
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
                        color: Theme.of(context).brightness == Brightness.light
                            ? AppColors.cardColorLT
                            : AppColors.cardColorDT,
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.pushNamed(context, RoutesName.loginView);
                                },
                                child: Icon(Icons.arrow_back, size: 24.sp),
                              ),
                              SizedBox(width: 10.w),
                              Text(
                                "Back to Login",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontFamily: GoogleFonts.poppins().fontFamily,
                                  color:
                                      Theme.of(context).brightness ==
                                          Brightness.light
                                      ? AppColors.textPrimaryColorLT
                                      : AppColors.textPrimaryColorDT,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          Container(
                            width: 70.w,
                            height: 40.h,
                            decoration: BoxDecoration(
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.light
                                  ? AppColors.accentColorLT
                                  : AppColors.accentColorDT,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Center(
                              child: Image.asset(
                                "assets/images/forkandknife.png",
                                width: 30.w,
                                height: 30.h,
                              ),
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "Forgot Password?",
                            style: TextStyle(
                              fontSize: 24,
                              fontFamily: GoogleFonts.poppins().fontFamily,
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.light
                                  ? AppColors.primaryColorLT
                                  : AppColors.primaryColorLT,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            "No worries! Enter your email and we'll send you a reset link.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 16,
                              fontFamily: GoogleFonts.poppins().fontFamily,
                              color:
                                  Theme.of(context).brightness ==
                                      Brightness.light
                                  ? AppColors.textPrimaryColorLT
                                  : AppColors.textPrimaryColorDT,
                            ),
                          ),
                          SizedBox(height: 15.h),
                          CustomFormField.customTextFormField(
                            context,
                            hintText: "Email Address",
                            controller: emailController,
                            icon: Icons.email,
                            hidePassword: false,
                          ),
                          SizedBox(height: 15.h),
                          LargeButton(btnText: "Send OTP", onPressed: () {}),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
