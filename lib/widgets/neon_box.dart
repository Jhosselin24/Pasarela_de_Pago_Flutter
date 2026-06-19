import 'package:flutter/material.dart';
import '../utils/neon_theme.dart';

class NeonBox extends StatelessWidget {
  final Widget child;
  final Color color;
  final double borderWidth;
  final BorderRadius? borderRadius;
  final EdgeInsetsGeometry? padding;

  const NeonBox({
    super.key,
    required this.child,
    this.color = NeonColors.primary,
    this.borderWidth = 1.5,
    this.borderRadius,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final br = borderRadius ?? BorderRadius.circular(16);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: NeonColors.bgCard,
        borderRadius: br,
        border: Border.all(color: color.withOpacity(0.7), width: borderWidth),
        boxShadow: [
          BoxShadow(color: color.withOpacity(0.35), blurRadius: 12, spreadRadius: 1),
          BoxShadow(color: color.withOpacity(0.15), blurRadius: 28, spreadRadius: 4),
        ],
      ),
      child: child,
    );
  }
}