import 'package:flutter/material.dart';

/// A single radial-gradient glow blob.
class Blob {
  const Blob({
    required this.color,
    required this.diameter,
    this.top,
    this.left,
    this.right,
    this.bottom,
  });

  final Color color;
  final double diameter;
  final double? top, left, right, bottom;
}

/// Renders a stack of soft radial glow blobs behind screen content.
class SoftBlobBackground extends StatelessWidget {
  const SoftBlobBackground({super.key, required this.blobs});

  final List<Blob> blobs;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: ClipRect(
        child: Stack(
          children: [
            for (final b in blobs)
              Positioned(
                top: b.top,
                left: b.left,
                right: b.right,
                bottom: b.bottom,
                child: Container(
                  width: b.diameter,
                  height: b.diameter,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [b.color, b.color.withValues(alpha: 0)],
                      stops: const [0.0, 0.7],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
