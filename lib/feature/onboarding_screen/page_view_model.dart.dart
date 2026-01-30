
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/core/image_manager/image_manager.dart';
import 'package:islami_application/core/text_manager/onboarding_text_manager.dart';

TextStyle onboardingTextStyle(double size) {
  return TextStyle(
    fontSize: size.sp,
    fontWeight: FontWeight.w700,
    fontFamily: "Janna",
    color: ColorsManager.gold,
  );
}
PageDecoration onboardingDecoration() {
  return const PageDecoration(
    pageColor: ColorsManager.black,
    contentMargin: EdgeInsets.zero,
    bodyPadding: EdgeInsets.zero,
    imagePadding: EdgeInsets.zero,
  );
}

final List<PageViewModel> slides = [
PageViewModel(
  decoration:  onboardingDecoration(),
  title: "",
bodyWidget: FittedBox(
  child: Column(
    children: [
      Image.asset(OnBoardingImage.islami,height: 151.h,),
      SizedBox(height: 79.h,),
      Image.asset(OnBoardingImage.frame,height: 415.h,),
      SizedBox(height: 79.h,),
      Text(OnboardingTextManager.welcome,textAlign: TextAlign.center,style: onboardingTextStyle(24),),
  ],
  ),
),
),
 PageViewModel(
decoration: onboardingDecoration(),
   title: "",
   bodyWidget: FittedBox(
     child: Column(
         children: [
           Image.asset(OnBoardingImage.islami,height: 151.h),
           SizedBox(height: 39.h,),
           Image.asset(OnBoardingImage.kabba,height: 415.h,),
           SizedBox(height: 39.h,),
           Text(OnboardingTextManager.welcomeIslami,textAlign: TextAlign.center
             ,style:  onboardingTextStyle(24)
             ),
          // SizedBox(height: 39.h,),
           Text(OnboardingTextManager.community,textAlign: TextAlign.center
             ,style:  onboardingTextStyle(20)
           ),
         ]),
   ),
 ),
  PageViewModel(
    decoration:  onboardingDecoration(),
    title: "",
    bodyWidget: FittedBox(
      child: Column(
          children: [
            Image.asset(OnBoardingImage.islami,height: 151.h,),
            SizedBox(height: 40.h,),
            Image.asset(OnBoardingImage.quran,height: 415.h,),
            Text(OnboardingTextManager.readingQuran,textAlign: TextAlign.center
              ,style: onboardingTextStyle(24),
            ),
            SizedBox(height: 40.h,),
            Text(OnboardingTextManager.mostGenerous,textAlign: TextAlign.center
              ,style: onboardingTextStyle(20),
            ),
          ]),
    ),
  ),
  PageViewModel(
    decoration:  onboardingDecoration(),
    title: "",
    bodyWidget: FittedBox(
      child: Column(
          children: [
            Image.asset(OnBoardingImage.islami,height: 151,),
            Image.asset(OnBoardingImage.bearish,height: 415,),
            Text(OnboardingTextManager.bearish,textAlign: TextAlign.center
              ,style: onboardingTextStyle(24),
              ),
            SizedBox(height: 40.h,),
            Text(OnboardingTextManager.mostHigh,textAlign: TextAlign.center
              ,style: onboardingTextStyle(20),
            ),
          ]),
    ),
  ),
  PageViewModel(
    decoration: onboardingDecoration(),
    title: "",
    bodyWidget: FittedBox(
      child: Column(
          children: [
            Image.asset(OnBoardingImage.islami,height: 151.h,),
            Image.asset(OnBoardingImage.radio,height: 415.h,),
            Text(OnboardingTextManager.radio,textAlign: TextAlign.center
              ,style: onboardingTextStyle(24),
            ),
            SizedBox(height: 39.h,),
            Text(OnboardingTextManager.listenQuran,textAlign: TextAlign.center
              ,style: onboardingTextStyle(20),
            ),
          ]),
    ),
  ),

];
