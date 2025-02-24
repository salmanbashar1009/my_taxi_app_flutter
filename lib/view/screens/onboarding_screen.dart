
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_taxi_app_flutter/core/theme.dart';
import 'package:my_taxi_app_flutter/routers/route_name.dart';
import 'package:my_taxi_app_flutter/view_model/onboarding_screen_provider.dart';
import 'package:provider/provider.dart';

class OnboardingScreen extends StatelessWidget {
   OnboardingScreen({super.key});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: Consumer<OnboardingScreenProvider>(
              builder: (context,onboardingProvider,child) {
                return PageView.builder(
                  itemCount:onboardingProvider.onboardingData.length,
                  onPageChanged: (int page) {
                    onboardingProvider.changeCurrentIndex(page);
                  },
                  itemBuilder: (context, index) {
                    return buildPage(
                      context,
                      image: onboardingProvider.onboardingData[index]['image'],
                      title: onboardingProvider.onboardingData[index]['title'],
                      description:
                      onboardingProvider.onboardingData[index]['description'],
                    );
                  },
                );
              }
            ),
          ),
          SizedBox(height: 24.r,),
          context.watch<OnboardingScreenProvider>().currentIndex == 2 ? SizedBox(
            width: 150.w,
            height: 50.h,
            child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: mainBlue
                ),
                onPressed: (){
                    Navigator.pushNamed(context, RouteName.loginScreen);
                },
                child: Text("Get Started",style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: white
                ),)),
          ) : SizedBox(),
          SizedBox(height: 32.h,),
          //page Indicator
          SizedBox(
            height: 20.h,
            child: Consumer<OnboardingScreenProvider>(
              builder: (context,onboardingProvider,child) {
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(onboardingProvider.onboardingData.length, (index){
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),

                      child: AnimatedContainer(
                        duration: Duration(microseconds: 300),
                        height: 12.r,
                        width:  12.r,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: onboardingProvider.currentIndex == index ? darkBlue : greyBlue500,
                        ),
                      ),
                    );
                  }),
                );
              }
            ),
          ),

          SizedBox(height: 100.h,),
        ],
      ),
    );
  }


  Column buildPage(
    BuildContext context, {
    required String image,
    required String title,
    required String description,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Image.asset(image, width: 335.w, height: 292.h, fit: BoxFit.contain),
        SizedBox(height: 78.h),
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        SizedBox(height: 16.h),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Text(
            description,
            style: Theme.of(context).textTheme.bodyMedium!.copyWith(

            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
