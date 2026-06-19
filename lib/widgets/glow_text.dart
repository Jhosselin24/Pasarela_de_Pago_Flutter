import 'package:flutter/material.dart';
import '../utils/neon_theme.dart';

class GlowText extends StatelessWidget {
  final String text;
  final TextStyle? style;
  final Color glowColor;
  final TextAlign? textAlign;

  const GlowText(
    this.text, {
    super.key,
    this.style,
    this.glowColor = NeonColors.primary,
    this.textAlign,
  });

  @override
  Widget build(BuildContext context) {
    final base = style ?? const TextStyle(color: NeonColors.textWhite, fontSize: 16);
    return Text(
      text,
      textAlign: textAlign,
      style: base.copyWith(
        shadows: [
          Shadow(color: glowColor.withOpacity(0.9), blurRadius: 8),
          Shadow(color: glowColor.withOpacity(0.5), blurRadius: 20),
        ],
      ),
    );
  }
}