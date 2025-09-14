import 'package:flutter/material.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class SimpleCard extends StatelessWidget {
  const SimpleCard({
    super.key,
    required this.child,
    this.padding,
    this.margin,
    this.borderRadius = 10,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double borderRadius;
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final textTheme = theme.textTheme;

    return Container(
      margin  : margin ?? const EdgeInsets.all( 7 ),
      padding : padding ?? const EdgeInsets.all( 15 ),
      decoration: _buildDecoration( theme, borderRadius ),
      clipBehavior: Clip.hardEdge,
      child: child,
    );
  }
  // -----------------------------------------------------
  BoxDecoration _buildDecoration(ThemeData themeData, double borderRadius ) => BoxDecoration(
    borderRadius: BorderRadius.circular( borderRadius ),
    border: Border.all( color: themeData.primaryColorDark.withValues(alpha: 0.3 ) ),
  );
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~