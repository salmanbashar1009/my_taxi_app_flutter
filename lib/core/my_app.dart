import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_taxi_app_flutter/core/theme.dart';
import 'package:my_taxi_app_flutter/routers/route_name.dart';
import 'package:my_taxi_app_flutter/view/screens/login_screen.dart';
import 'package:my_taxi_app_flutter/view/screens/onboarding_screen.dart';

class MyApp extends StatelessWidget {
  final double deviceWidth = 360.0;
  final double deviceHeight = 812.0;

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(deviceWidth, deviceHeight),
      minTextAdapt: true,
      child: Builder(
        builder: (context) {
          // Make sure the context inside Builder is fully initialized.
          return MaterialApp(
            title: "My Taxi",
            debugShowCheckedModeBanner: false,
            theme: themeData(),
            themeMode: ThemeMode.light,
            initialRoute: RouteName.onboardingScreen,
            routes: {
              RouteName.onboardingScreen: (context) => OnboardingScreen(),
              RouteName.loginScreen: (context) => LoginScreen(),
            },
          );
        },
      ),
    );
  }
}
