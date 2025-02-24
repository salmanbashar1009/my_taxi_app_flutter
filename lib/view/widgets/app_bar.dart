

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:my_taxi_app_flutter/core/theme.dart';

AppBar appBar (BuildContext context,String title){
  return AppBar(
    backgroundColor: Color(0xFFF6F8FA),
leadingWidth: 70,
    leading: GestureDetector(
      onTap: (){
        Navigator.pop(context);
      },
      child: Padding(
        padding:  EdgeInsets.only(left: 16.0.w),
        child: Container(
          width: 40.w,
          height: 40.h,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color:white
          ),
          child: Icon(Icons.arrow_back,color: Color(0xFF333333),),
        ),
      ),
    ),
    title: Text(title),
  );
}