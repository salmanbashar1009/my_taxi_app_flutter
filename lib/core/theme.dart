import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

const Color white = Color(0xFFFFFFFF);
const Color lightBlue = Color(0xFF2558EB);
const Color darkBlue = Color(0xFF172754);
const Color mainBlue = Color(0xFF1E3A8A);
const Color greyBlack400 = Color(0xFF4A4C56);
const Color greyBlack500 = Color(0xFF1D1F2C);
const Color greyBlue500 = Color(0xFFD1DEF2);

ThemeData themeData() {
  return ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: white,
    appBarTheme: AppBarTheme(backgroundColor: white),
    primaryColor: mainBlue,
    textTheme: TextTheme(
      titleLarge: GoogleFonts.inter(
        fontSize: 28.sp,
        fontWeight: FontWeight.w500,
        color: greyBlack400
      ),
      titleMedium: GoogleFonts.inter(
          fontSize: 24.sp,
          fontWeight: FontWeight.w600,
          color: greyBlack400
      ),
      titleSmall: GoogleFonts.inter(
          fontSize: 20.sp,
          fontWeight: FontWeight.w600,
          color: greyBlack400
      ),
      bodyLarge: GoogleFonts.inter(
          fontSize: 16.sp,
          fontWeight: FontWeight.w600,
          color: greyBlack400
      ),
      bodyMedium: GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF4A4C56)
      ),
      bodySmall: GoogleFonts.inter(
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
          color: Color(0xFF4A4C56)
      ),
    )
  );
}
