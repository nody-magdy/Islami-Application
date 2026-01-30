import 'package:flutter/material.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 2,
      color: ColorsManager.white,
      margin: EdgeInsets.symmetric(horizontal: 64,vertical: 10),
    );
  }
}
