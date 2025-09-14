import 'package:flutter/material.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class LogoBlack extends StatelessWidget {
  final double width;
  final double? height;

  const LogoBlack({super.key, this.width = 60, this.height});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/images/logo-black.png',
      width: width,
      height: height,
    );
  }
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~