
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';

class DinnerView extends StatefulWidget {
  const DinnerView({super.key});

  @override
  State<DinnerView> createState() => _DinnerViewState();
}

class _DinnerViewState extends State<DinnerView> {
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
