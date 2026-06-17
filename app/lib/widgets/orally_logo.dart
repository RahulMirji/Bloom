import 'package:flutter/material.dart';
import '../theme.dart';

/// The "Orally" brand mark: a soft gradient tooth with a magnifier overlay.
class OrallyLogo extends StatelessWidget {
  const OrallyLogo({super.key, this.size = 36});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _LogoPainter()),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 36;
    Offset p(double x, double y) => Offset(x * s, y * s);

    // Tooth body
    final tooth = Path()
      ..moveTo(18 * s, 4 * s)
      ..cubicTo(14.5 * s, 4 * s, 12 * s, 6.5 * s, 12 * s, 9.5 * s)
      ..cubicTo(12 * s, 11 * s, 12.5 * s, 12.3 * s, 12.3 * s, 13.7 * s)
      ..cubicTo(11.9 * s, 16.5 * s, 9 * s, 17.7 * s, 9 * s, 21 * s)
      ..cubicTo(9 * s, 25.5 * s, 12.5 * s, 28 * s, 18 * s, 28 * s)
      ..cubicTo(23.5 * s, 28 * s, 27 * s, 25.5 * s, 27 * s, 21 * s)
      ..cubicTo(27 * s, 17.7 * s, 24.1 * s, 16.5 * s, 23.7 * s, 13.7 * s)
      ..cubicTo(23.5 * s, 12.3 * s, 24 * s, 11 * s, 24 * s, 9.5 * s)
      ..cubicTo(24 * s, 6.5 * s, 21.5 * s, 4 * s, 18 * s, 4 * s)
      ..close();
    final toothPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFD8A8FF), AppColors.violet],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawPath(tooth, toothPaint);

    // Magnifier glass
    final glassFill = Paint()..color = Colors.white.withValues(alpha: 0.7);
    canvas.drawCircle(p(25, 23), 7 * s, glassFill);
    final stroke = Paint()
      ..color = AppColors.purple
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2 * s
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(p(25, 23), 7 * s, stroke);
    canvas.drawLine(p(30, 28.5), p(33.5, 32), stroke..strokeWidth = 2.2 * s);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
