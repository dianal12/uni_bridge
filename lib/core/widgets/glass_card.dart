import 'dart:ui';
import 'package:flutter/material.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final bool isDark;
  const GlassCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.isDark = false});

  @override
  Widget build(BuildContext context) {
    final color = isDark ? Colors.black : Colors.white;
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
        child: Container(
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            border: Border.all(color: color.withOpacity(0.1)),
            borderRadius: BorderRadius.circular(18),
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}