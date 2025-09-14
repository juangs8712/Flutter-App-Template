import 'dart:math';

import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class CachedImageWidget extends StatelessWidget {
  const CachedImageWidget({
    super.key,
    required this.imageUrl,
    this.width = 32,
    this.height,
    this.fit = BoxFit.contain,
    this.borderRadius,
    this.useBoxShadow = true,
  });

  final String imageUrl;
  final double? width, height;
  final BoxFit fit;
  final BorderRadiusGeometry? borderRadius;
  final bool useBoxShadow;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // final textTheme = theme.textTheme;
    double loadingSize = min(22, min(width ?? 22, height ?? 22));

    return Container(
      padding: const EdgeInsets.all(1),
      decoration: _buildDecoration(theme),
      clipBehavior: Clip.hardEdge,
  
      child: CachedNetworkImage(
        width: width,
        height: height,
        imageUrl: imageUrl,
        fit: fit,
        // httpHeaders: const { "Authorization" : "WvnRGO0sgExVqAZbf5YInCgJvugTadQV9lx6T4WgTHOEC2VIqNMpNHXlBP3k"},
        placeholder: (context, url) => Center(
          child: SizedBox(
            width: loadingSize,
            height: loadingSize,
            child: const AspectRatio(
              aspectRatio: 1.0,
              child: CircularProgressIndicator.adaptive(strokeWidth: 2),
            ),
          ),
        ),
        errorWidget: (context, url, error) =>
          Image.asset(
            'assets/images/placeholder.jpg',
            width: width,
            height: height,
            fit: fit,
          ),
      ),
    );
  }

  // -----------------------------------------------------
  BoxDecoration _buildDecoration( ThemeData theme ) {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: borderRadius,
      boxShadow: useBoxShadow
        ? [
            BoxShadow(
              color: theme.primaryColorDark.withAlpha(50),
              offset: const Offset(0, 1),
              blurRadius: 1,
            )
          ]
        : null,
    );
  }
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
