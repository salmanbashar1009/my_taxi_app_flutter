import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_taxi_app_flutter/view_model/onboarding_screen_provider.dart';
import 'package:provider/provider.dart';

import 'core/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  //set device orientation to portrait
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  //Ensures ScreenUtil is ready
  await ScreenUtil.ensureScreenSize();

  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<OnboardingScreenProvider>(
            create: (_) => OnboardingScreenProvider(),
          )
        ],

          child: MyApp()

      )
  );
}


