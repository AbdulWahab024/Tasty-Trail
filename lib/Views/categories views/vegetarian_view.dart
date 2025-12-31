
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class VegetarianView extends StatefulWidget {
  const VegetarianView({super.key});

  @override
  State<VegetarianView> createState() => _VegetarianViewState();
}

class _VegetarianViewState extends State<VegetarianView> {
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
