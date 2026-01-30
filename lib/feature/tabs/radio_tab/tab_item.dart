
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabItem extends StatelessWidget {
  String label;
  Color selectedBgColor;
  Color  selecteFgColor;
  Color unselectedBgColor;
  Color unselecteFgColor;
  bool isSelected;

   TabItem({super.key,required this.label,required this.isSelected,
     required this.selectedBgColor,required this.selecteFgColor,required this.unselectedBgColor,
   required this.unselecteFgColor});

  @override
  Widget build(BuildContext context) {
    return Container(
     decoration: BoxDecoration(
       borderRadius: BorderRadius.circular(16.r),
           color: isSelected ? selectedBgColor:unselectedBgColor,
     ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(label,style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16.sp,
          fontFamily: "Janna",color: isSelected ? selecteFgColor:unselecteFgColor),)
        ],

      ),
    );
  }
}
