
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:flutter/material.dart';
import 'package:islami_application/core/colors_manager/colors_Manager.dart';
import 'package:islami_application/feature/home_screen/home_screen.dart';
import 'package:islami_application/feature/onboarding_screen/page_view_model.dart.dart';

import '../../core/prefs_manager/prefs_manager.dart';
import '../../core/route_manager/route_manager.dart';

class OnboardingScreen extends StatefulWidget {
   const OnboardingScreen({super.key});

   @override
   State<OnboardingScreen> createState() => _OnboardingScreenState();
 }

 class _OnboardingScreenState extends State<OnboardingScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    PrefsManager.saveOnboarding();
  }
   @override
   Widget build(BuildContext context) {
     return IntroductionScreen(
       globalBackgroundColor: ColorsManager.black,
       dotsDecorator: DotsDecorator(
         color: ColorsManager.grey,
         size: Size(7.w, 7.h),
         activeColor: ColorsManager.gold,
        activeSize: Size(18.w,7.h),
         activeShape: RoundedRectangleBorder(
           borderRadius: BorderRadius.circular(16.r),
         ),
       ),
       pages: slides,
       showSkipButton: false,
       showBackButton: true,
       back: const Text("Back", style: TextStyle(fontFamily: "Janna",
           fontSize: 16, fontWeight: FontWeight.w700,
           color: Color(0xFFE2BE7F)),),
       next: const Text("Next", style: TextStyle(fontFamily: "Janna",
           fontSize: 16, fontWeight: FontWeight.w700,
           color: Color(0xFFE2BE7F)),),
       done: const Text("Finish", style: TextStyle(fontFamily: "Janna",
           fontSize: 16, fontWeight: FontWeight.w700,
           color: Color(0xFFE2BE7F)),),
       onDone: () => goHome()
        // await PrefsManager.saveOnboarding();
        // Navigator.pushReplacementNamed(context, RouteManager.home);


     );
   }
   void goHome(){
     Navigator.pushReplacementNamed(context, RouteManager.home);
   }
 }
