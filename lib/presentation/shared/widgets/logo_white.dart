import 'package:flutter/material.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LogoWhite extends StatelessWidget {
  final double width;
  final double? height;
  const LogoWhite({super.key, this.width = 60, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo-white.png',
      width: width,
      height: height,
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~