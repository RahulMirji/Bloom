import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/status_bar.dart';
import '../widgets/soft_blobs.dart';

/// SCREEN 3 — Clean Progress diagnostic view.
class CleanProgressScreen extends StatefulWidget {
  const CleanProgressScreen({super.key, required this.onPrev});

  final VoidCallback onPrev;

  @override
  State<CleanProgressScreen> createState() => _CleanProgressScreenState();
}

class _CleanProgressScreenState extends State<CleanProgressScreen> {
  int _timer = 25;
  bool _running = false;
  Timer? _ticker;

  void _toggleTimer() {
    setState(() => _running = !_running);
    _ticker?.cancel();
    if (_running) {
      _ticker = Timer.periodic(const Duration(seconds: 1), (_) {
        setState(() => _timer = _timer <= 0 ? 120 : _timer - 1);
      });
    }
  }

  String get _formatted {
    final m = (_timer ~/ 60).toString().padLeft(2, '0');
    final s = (_timer % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment(-0.7, -1),
          end: Alignment(0.7, 1),
          colors: [
            Color(0xFFF5E8F0),
            Color(0xFFF0D8E8),
            Color(0xFFE8C8D8),
            Color(0xFFE0C0D0),
          ],
          stops: [0, 0.3, 0.6, 1],
        ),
      ),
      child: Stack(
        children: [
          const SoftBlobBackground(
            blobs: [
              Blob(color: Color(0x80DCAAC8), diameter: 300, top: -60, left: -40),
              Blob(color: Color(0x66C896B4), diameter: 280, top: 80, right: -50),
            ],
          ),
          SafeArea(
            bottom: false,
            child: Column(
              children: [
                const FauxStatusBar(),
                _header(),
                Expanded(child: _hero()),
                _metricsCard(),
                const HomeIndicator(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 10, 24, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: widget.onPrev,
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.55),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white.withValues(alpha: 0.75)),
              ),
              child: const Icon(Icons.chevron_left,
                  size: 22, color: Color(0xFF475569)),
            ),
          ),
          Expanded(
            child: Center(
              child: Text(
                'Clean Progress',
                style: poppins(size: 16, weight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(width: 36),
        ],
      ),
    );
  }

  Widget _hero() {
    return Stack(
      children: [
        // The 3D dental jaw image.
        Positioned.fill(
          child: Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Image.asset(
              'assets/images/teeth.png',
              fit: BoxFit.contain,
              alignment: Alignment.topCenter,
            ),
          ),
        ),
        // Pulsing risk marker near the upper-right molar.
        const Positioned(right: 70, top: 120, child: _PulseDot()),
        // "Early Risk" label.
        Positioned(
          bottom: 60,
          left: 24,
          child: _pill('Early Risk', alpha: 0.85),
        ),
        // Risk percentage pill.
        Positioned(
          bottom: 60,
          right: 24,
          child: _pill('15–25%', alpha: 0.9),
        ),
      ],
    );
  }

  Widget _pill(String text, {required double alpha}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: alpha),
        borderRadius: BorderRadius.circular(99),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(text, style: poppins(size: 13, weight: FontWeight.w800)),
    );
  }

  Widget _metricsCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(36),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Container(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.75),
              borderRadius: BorderRadius.circular(36),
              border: Border.all(color: Colors.white.withValues(alpha: 0.9)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    _Gauge(
                      label: 'Coverage',
                      pct: 85,
                      colors: [AppColors.blue300, AppColors.blue],
                    ),
                    _Gauge(
                      label: 'Pressure',
                      pct: 90,
                      colors: [AppColors.violet300, Color(0xFF7C3AED)],
                    ),
                    _Gauge(
                      label: 'Scrubbing',
                      pct: 75,
                      colors: [AppColors.pink300, AppColors.pink],
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: _toggleTimer,
                  child: Container(
                    width: double.infinity,
                    height: 52,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: const Color(0x66C8C8DC),
                      ),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _formatted,
                      style: poppins(
                        size: 22,
                        weight: FontWeight.w900,
                        color: AppColors.slate900,
                        letterSpacing: 1,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// A circular percentage gauge with a gradient arc.
class _Gauge extends StatelessWidget {
  const _Gauge({
    required this.label,
    required this.pct,
    required this.colors,
  });

  final String label;
  final int pct;
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: 64,
          height: 64,
          child: CustomPaint(
            painter: _GaugePainter(pct / 100, colors),
            child: Center(
              child: Text(
                '$pct%',
                style: poppins(size: 13, weight: FontWeight.w900),
              ),
            ),
          ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: poppins(
            size: 10,
            weight: FontWeight.w700,
            color: AppColors.slate500,
          ),
        ),
      ],
    );
  }
}

class _GaugePainter extends CustomPainter {
  _GaugePainter(this.progress, this.colors);

  final double progress;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    const r = 26.0;
    final center = Offset(size.width / 2, size.height / 2);

    // Track
    final track = Paint()
      ..color = const Color(0x4DC8C8DC)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;
    canvas.drawCircle(center, r, track);

    // Progress arc
    final arc = Paint()
      ..shader = LinearGradient(colors: colors).createShader(
        Rect.fromCircle(center: center, radius: r),
      )
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: r),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      arc,
    );
  }

  @override
  bool shouldRepaint(covariant _GaugePainter old) =>
      old.progress != progress;
}

/// A pulsing dot marker used to highlight an at-risk tooth.
class _PulseDot extends StatefulWidget {
  const _PulseDot();

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 2),
  )..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 28,
      height: 28,
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value;
          return Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 20 + 8 * t,
                height: 20 + 8 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pink400.withValues(alpha: 0.3 * (1 - t)),
                ),
              ),
              Container(
                width: 12,
                height: 12,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.pink.withValues(alpha: 0.8),
                ),
              ),
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
