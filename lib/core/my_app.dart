import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_taxi_app_flutter/core/theme.dart';
import 'package:my_taxi_app_flutter/view/screens/onboarding_screen.dart';

class MyApp extends StatelessWidget {

 final  double deviceWidth = 360.0;
 final  double deviceHeight = 812.0;

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      minTextAdapt: true,
      designSize: Size(deviceWidth,deviceHeight),
      builder: (context,child){
        return MaterialApp(
          title: "My Taxi",
          debugShowCheckedModeBanner: false,
          theme: themeData(),
          home: OnboardingScreen(),

        );
      },
    );
  }
}