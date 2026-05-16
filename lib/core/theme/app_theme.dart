import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  static const Color primaryBlueColor = Color(0xFF2b70a8);
  static const Color primaryRedColor = Color(0xFFa52b2b);
  static const Color secondaryRedColor = Color(0xFFce3536);
  static const Color backgroundColor = Color.fromARGB(255, 255, 241, 251);
  static const Color darkColor =  Color(0xff282727);
  static const Color whiteColor = Colors.white;
  static const Color subtle = Color(0xFF6c6c6c);
  static const Color surface = Color(0xFFf5f5f5);
  static const Color gold = Color.fromARGB(255, 235, 187, 30);

  static TextStyle primaryText = GoogleFonts.poppins(color: darkColor);

  static const FontWeight light = FontWeight.w300;
  static const FontWeight regular = FontWeight.w400;
  static const FontWeight medium = FontWeight.w500;
  static const FontWeight semibold = FontWeight.w600;
  static const FontWeight bold = FontWeight.w700;


}