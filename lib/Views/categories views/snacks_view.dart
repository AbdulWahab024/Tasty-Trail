
import 'package:flutter/material.dart';
import 'package:tasty_trail/Utils/constants/AppColors.dart';
class SnacksView extends StatefulWidget {
  const SnacksView({super.key});

  @override
  State<SnacksView> createState() => _SnacksViewState();
}

class _SnacksViewState extends State<SnacksView> {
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
