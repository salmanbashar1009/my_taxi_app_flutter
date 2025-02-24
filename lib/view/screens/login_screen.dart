import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:my_taxi_app_flutter/core/theme.dart';
import 'package:my_taxi_app_flutter/view/widgets/app_bar.dart';
import 'package:my_taxi_app_flutter/view/widgets/phone_number_input.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF6F8FA),
      appBar: appBar(context,""),
      body: SafeArea(
        child: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 32.h,),
              Image.asset("assets/images/cars.png",width: 335.w,height: 130.h,fit: BoxFit.contain,),
              SizedBox(height: 48.h,),
              Text("Enter your mobile nubmer",style: Theme.of(context).textTheme.bodyLarge!.copyWith(color: greyBlack500),),
              SizedBox(height: 10.h,),
              PhoneNumberInput(),
              SizedBox(height:24.h,),
              SizedBox(
                width: double.infinity,
                height: 50.h,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: mainBlue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(99.r)
                    )
                  ),
                  onPressed: (){},
                  child: Text("Continue",style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: white,
                    fontWeight: FontWeight.w400,
                    fontFamily: "Inter"
                  ),),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}


