
import 'package:islami_application/feature/sura_details_screen/sura_details_screen.dart';

import '../../feature/home_screen/home_screen.dart';
import '../../feature/onboarding_screen/onboarding_screen.dart';

class RouteManager {
  static const String onboarding = "/OnboardingScreen";
  static const String home = "/HomeScreen";
  static const String sura = "/SuraDetailsScreen";

  static final routes = {
   onboarding: (context) => const OnboardingScreen(),
    home: (context) => const HomeScreen(),
    sura : (context) => const SuraDetailsScreen()
  };
}


