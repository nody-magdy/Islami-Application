import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:device_preview/device_preview.dart';
import 'package:islami_application/core/prefs_manager/prefs_manager.dart';
import 'package:islami_application/core/route_manager/route_manager.dart';
import 'config/theme_manager/theme_manager.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
 await  PrefsManager.init();
  runApp( IslamiApp());
}

class IslamiApp extends StatelessWidget {
  const IslamiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeManager.darkTheme,
          locale: DevicePreview.locale(context),
          builder: DevicePreview.appBuilder,
          routes: RouteManager.routes,
         initialRoute: PrefsManager.getOnboarding() == false ? RouteManager.onboarding: RouteManager.home
        );
      },
    );
  }
}
