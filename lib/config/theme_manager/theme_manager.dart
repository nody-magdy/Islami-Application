
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/colors_manager/colors_Manager.dart';
class ThemeManager{
    static final ThemeData darkTheme =ThemeData(
    scaffoldBackgroundColor: ColorsManager.black,
      appBarTheme: AppBarThemeData(
        backgroundColor: ColorsManager.black,
        foregroundColor: ColorsManager.gold,
        titleTextStyle: TextStyle(
          fontSize: 20,fontWeight: FontWeight.bold,fontFamily: "Janna",
          color: ColorsManager.gold
        )
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorsManager.gold,
        selectedItemColor: ColorsManager.white,
        unselectedItemColor: ColorsManager.black,
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: true,
        showUnselectedLabels: false,
      ),
inputDecorationTheme: InputDecorationThemeData(
  border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r)
  ),
  hintStyle:  TextStyle(fontFamily: "Janna",
    fontWeight: FontWeight.w700,
    fontSize: 16.sp,color: ColorsManager.lightGold
  ),
  prefixIconColor: ColorsManager.gold,
  enabledBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(10.r),
    borderSide: BorderSide(
      color: ColorsManager.gold,
      width: 1.w,
    )
  ),
  focusedBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(16.r),
    borderSide: BorderSide(
      color: ColorsManager.gold,
      width: 1.w,
    ),
  ),
),
   textTheme: TextTheme(
     titleSmall: TextStyle(fontSize: 16.sp,fontFamily: "Janna",
       fontWeight: FontWeight.bold,color: ColorsManager.white
     ),
     titleMedium:  TextStyle(fontSize: 20.sp,
       fontWeight: FontWeight.w700,fontFamily: "Janna",
       color: ColorsManager.gold,
     ),
     titleLarge: TextStyle(fontSize: 24.sp,
         fontWeight: FontWeight.w700,fontFamily: "Janna",
       color: ColorsManager.black,
     ),
     bodySmall: TextStyle(fontSize: 16.sp,fontWeight: FontWeight.bold,
       fontFamily: "Janna",color: ColorsManager.lightGold
     ),
       bodyMedium: TextStyle(fontSize: 20.sp,fontWeight: FontWeight.bold,
         fontFamily: "Janna",color: ColorsManager.white
       ),
       bodyLarge: TextStyle(fontSize: 24,fontFamily: "Janna",
           fontWeight: FontWeight.bold,color: ColorsManager.gold
       ),
   ),
  );
}