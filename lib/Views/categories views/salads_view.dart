
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class SaladsView extends StatefulWidget {
  const SaladsView({super.key});

  @override
  State<SaladsView> createState() => _SaladsViewState();
}

class _SaladsViewState extends State<SaladsView> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: Theme.of(context).brightness == Brightness.light
            ? [Colors.white, AppColors.secondaryColorLT] // light theme
            : [AppColors.backgroundColorDT, AppColors.cardColorDT],
            begin: Alignment.topLeft, end: Alignment.bottomRight
        ),
      ),
    );
  }
}
