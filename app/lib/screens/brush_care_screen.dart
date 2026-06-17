import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';

// Minimal placeholder widgets for compilation stability
class FauxStatusBar extends StatelessWidget { const FauxStatusBar({super.key}); @override Widget build(BuildContext context) => const SizedBox(height: 10); }
class HomeIndicator extends StatelessWidget { const HomeIndicator({super.key}); @override Widget build(BuildContext context) => const SizedBox(height: 8); }
class SoftBlobBackground extends StatelessWidget {
  final List<Blob> blobs;
  const SoftBlobBackground({super.key, required this.blobs});
  @override Widget build(BuildContext context) => Stack(
        children: blobs
            .map((b) => Positioned(
                  top: b.top,
                  bottom: b.bottom,
                  left: b.left,
                  right: b.right,
                  child: ImageFiltered(
                    imageFilter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
                    child: Container(
                      width: b.diameter,
                      height: b.diameter,
                      decoration: BoxDecoration(color: b.color, shape: BoxShape.circle),
                    ),
                  ),
                ))
            .toList(),
      );
}
class Blob {
  final Color color; final double diameter; final double? top; final double? bottom; final double? left; final double? right;
  const Blob({required this.color, required this.diameter, this.top, this.bottom, this.left, this.right});
}
// --------------------------------------------------------------------

/// SCREEN 2 — Smart Brush Care dashboard (Pixel-Perfect Version).
class BrushCareScreen extends StatefulWidget {
  const BrushCareScreen({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  State<BrushCareScreen> createState() => _BrushCareScreenState();
}

class _BrushCareScreenState extends State<BrushCareScreen> {
  String _mode = 'Clean';
  static const int cycles = 136;
  static const int worn = 60;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE3DCF7), Color(0xFFF1E6F9), Color(0xFFDCD6F5)],
          ),
        ),
        child: Stack(
          children: [
            const SoftBlobBackground(
              blobs: [
                Blob(color: Color(0x99C4A6FF), diameter: 400, top: -100, right: -80),
                Blob(color: Color(0x80FFA6EB), diameter: 350, bottom: 80, left: -80),
              ],
            ),
            SafeArea(
              bottom: false,
              child: Column(
                children: [
                  const FauxStatusBar(),
                  _header(),
                  Expanded(child: _glassCard()),
                ],
              ),
            ),
            _tabBar(),
            const Align(
              alignment: Alignment.bottomCenter,
              child: HomeIndicator(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.slate900.withOpacity(0.08),
                ),
                alignment: Alignment.center,
                child: Icon(
                  Icons.person_rounded,
                  size: 26,
                  color: AppColors.slate900,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Hi, John',
                style: poppins(size: 18, weight: FontWeight.w700, color: AppColors.slate900),
              ),
            ],
          ),
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.4),
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white.withOpacity(0.6), width: 1),
            ),
            child: const Icon(Icons.sort, size: 20, color: AppColors.slate900),
          ),
        ],
      ),
    );
  }

  Widget _glassCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 100),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(44),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.45),
              borderRadius: BorderRadius.circular(44),
              border: Border.all(color: Colors.white.withOpacity(0.7), width: 1.5),
            ),
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Smart\nBrush Care',
                  style: poppins(
                    size: 32,
                    weight: FontWeight.w800,
                    color: AppColors.slate900,
                    height: 1.15,
                  ),
                ),
                Expanded(child: _brushLayoutArea()),
                _statsRow(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _brushLayoutArea() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final double width = constraints.maxWidth;
        final double height = constraints.maxHeight;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // Toothbrush rendered contextually centered right
            Positioned(
              right: -10,
              top: 0,
              bottom: 0,
              width: width * 0.55,
              child: Image.asset(
                'assets/images/brush.png',
                fit: BoxFit.contain,
              ),
            ),
            
            // Mode Selectors dynamically shifted horizontally to create the target arc shape
            Positioned(
              left: 0,
              top: height * 0.15,
              child: _arcModeRow('Clean', const Color(0xFFCCA9F9), xOffset: 35),
            ),
            Positioned(
              left: 0,
              top: height * 0.44,
              child: _arcModeRow('Protect', const Color(0xFFC5BAF8), xOffset: 10),
            ),
            Positioned(
              left: 0,
              top: height * 0.72,
              child: _arcModeRow('Sense', const Color(0xFFC0CAF5), xOffset: 25),
            ),
          ],
        );
      },
    );
  }

  Widget _arcModeRow(String label, Color circleLineColor, {required double xOffset}) {
    final bool isSelected = _mode == label;
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: xOffset),
        GestureDetector(
          onTap: () => setState(() => _mode = label),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: isSelected ? Colors.white : Colors.white.withOpacity(0.4),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: Colors.white.withOpacity(0.8), width: 1),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.04),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ]
                  : [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _getModeIcon(label, isSelected),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: poppins(
                    size: 14, 
                    weight: isSelected ? FontWeight.w700 : FontWeight.w600,
                    color: AppColors.slate900,
                  ),
                ),
              ],
            ),
          ),
        ),
        // Smooth curved vector mapping connector representation
        CustomPaint(
          size: const Size(40, 2),
          painter: _SolidConnectorPainter(color: circleLineColor.withOpacity(0.5)),
        ),
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            color: circleLineColor,
            shape: BoxShape.circle,
          ),
        ),
      ],
    );
  }

  Widget _getModeIcon(String label, bool active) {
    switch (label) {
      case 'Clean':
        return Icon(Icons.clean_hands_outlined, size: 16, color: active ? Colors.purple : AppColors.slate500);
      case 'Protect':
        return Icon(Icons.shield_outlined, size: 16, color: active ? Colors.pink : AppColors.slate500);
      default:
        return Icon(Icons.psychology_outlined, size: 16, color: active ? Colors.blue : AppColors.slate500);
    }
  }

  Widget _statsRow() {
    return Row(
      children: [
        Expanded(
          child: _statCard('Your Cycles', '$cycles', const Color(0xFFEBE3FA), null),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: _statCard('Worn Brush', '$worn%', const Color(0xFFFCE8F3), Icons.error_outline),
        ),
      ],
    );
  }

  Widget _statCard(String label, String value, Color iconBg, IconData? optionalIcon) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withOpacity(0.9), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: iconBg,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Icon(
                    optionalIcon ?? Icons.loop, 
                    size: 16, 
                    color: optionalIcon != null ? Colors.pinkAccent : Colors.purpleAccent
                  ),
                ),
              ),
              const Icon(Icons.north_east, size: 16, color: AppColors.slate900),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            label,
            style: poppins(size: 13, weight: FontWeight.w600, color: AppColors.slate500),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: poppins(size: 28, weight: FontWeight.w800, color: AppColors.slate900),
          ),
        ],
      ),
    );
  }

  Widget _tabBar() {
    return Positioned(
      bottom: 24,
      left: 24,
      right: 24,
      child: Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(
              height: 76,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(40),
                border: Border.all(color: Colors.white.withOpacity(0.6), width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Dynamic Multi-colored Glass Orb active identifier matching Img 1
                  Container(
                    width: 54,
                    height: 54,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [Color(0xFFFF94E6), Color(0xFF86A8FF), Colors.transparent],
                        stops: [0.1, 0.6, 1.0],
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.8),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.home_rounded, color: AppColors.slate900, size: 22),
                      ),
                    ),
                  ),
                  _tabIcon(Icons.auto_awesome_outlined),
                  _tabIcon(Icons.dark_mode_outlined),
                  _tabIcon(Icons.favorite_border_rounded),
                  _tabIcon(Icons.settings_outlined),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _tabIcon(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: IconButton(
        onPressed: () {},
        icon: Icon(icon, size: 22, color: AppColors.slate900.withOpacity(0.7)),
      ),
    );
  }
}

class _SolidConnectorPainter extends CustomPainter {
  final Color color;
  _SolidConnectorPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.0
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(0, size.height / 2);
    path.lineTo(size.width, size.height / 2);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}