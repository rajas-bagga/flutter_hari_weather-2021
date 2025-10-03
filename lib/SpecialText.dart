import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SpecialText extends StatelessWidget {
  final String text;
  final double fontSize;
  final Color color;
  final TextAlign center;
  final bool isBold;

  const SpecialText(
      {this.text = "",
      this.fontSize = 20,
      this.color = Colors.white,
      this.center = TextAlign.start,
      this.isBold = false});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontFamily: GoogleFonts.merriweather().fontFamily,
          fontWeight: (() {
            if (isBold == true) return FontWeight.w600;
          }())),
    );
  }
}
