

import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class DessertsView extends StatefulWidget {
  const DessertsView({super.key});

  @override
  State<DessertsView> createState() => _DessertsView();
}

class _DessertsView extends State<DessertsView> {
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
