
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';

class CustomRadioTab extends StatelessWidget {
  CustomRadioTab({super.key, required this.text,required this.image,required this.playIcon,required this.volume});

 final ImageProvider image;
  final String text;
  final Widget playIcon;
  final Widget volume;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 390.w,
      height: 133.w,
      decoration: BoxDecoration(
          color: ColorsManager.gold,
          borderRadius: BorderRadius.circular(20)
      ),
      child: Stack(
        children: [
          Align(
            alignment: Alignment.bottomCenter,
              child: Image(image: image)),
          Padding(
            padding:  REdgeInsets.only(top : 8 ),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: Text(text,style:TextStyle(
                    fontSize: 20.sp,
                    fontFamily: "Janna",
                    fontWeight: FontWeight.w700,
                    color: ColorsManager.black,),
                  ),
                ),
                SizedBox(height: 12.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(onPressed: (){}, icon: playIcon),
                    IconButton(onPressed: (){}, icon: volume),
                  ],
                )


                      ],
                    ),
                ),
              ],
            ),
    );
  }
}