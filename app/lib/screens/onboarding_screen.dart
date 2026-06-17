import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/status_bar.dart';

/// SCREEN 1 — Onboarding: "Advanced Care Starts Here".
///
/// Uses the full-bleed `onboarding-bg.png` artwork as the background and
/// overlays the functional UI (logo, Skip, heading, dots and the Next CTA).
class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key, required this.onNext});

  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    // Reference artboard is 375pt wide; scale all metrics from that baseline.
    final s = (MediaQuery.of(context).size.width / 375.0).clamp(0.85, 1.6);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Full-screen onboarding artwork.
          Positioned.fill(
            child: Image.asset(
              'assets/images/onboarding-bg.png',
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          SafeArea(
            bottom: false,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const FauxStatusBar(),
                SizedBox(height: 8 * s),
                _header(s),
                SizedBox(height: 32 * s),
                _heading(s),
                SizedBox(height: 16 * s),
                _subtitle(s),
                SizedBox(height: 24 * s),
                _dots(s),
                const Spacer(),
                _cta(s),
                const HomeIndicator(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _header(double s) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24 * s),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          TextButton(
            onPressed: onNext,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'Skip',
              style: TextStyle(
                fontSize: 16 * s,
                fontWeight: FontWeight.w500,
                color: AppColors.slate400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _heading(double s) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24 * s),
      child: Text(
        'Advanced Care\nStarts Here',
        style: TextStyle(
          fontSize: 38 * s,
          fontWeight: FontWeight.w700,
          color: AppColors.slate900,
          height: 1.15,
          letterSpacing: -0.5,
        ),
      ),
    );
  }

  Widget _subtitle(double s) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24 * s),
      child: Text(
        'Precision technology designed\nfor better oral health',
        style: TextStyle(
          fontSize: 15 * s,
          fontWeight: FontWeight.w400,
          color: AppColors.slate400,
          height: 1.4,
        ),
      ),
    );
  }

  Widget _dots(double s) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 24 * s),
      child: Row(
        children: [
          _dot(28 * s, 6 * s, const BoxDecoration(color: AppColors.ink)),
          SizedBox(width: 6 * s),
          _dot(
            24 * s,
            6 * s,
            const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFE5A4FF), Color(0xFFFFB7D5)],
              ),
            ),
          ),
          SizedBox(width: 6 * s),
          _dot(6 * s, 6 * s, const BoxDecoration(color: AppColors.ink)),
        ],
      ),
    );
  }

  Widget _dot(double width, double height, BoxDecoration deco) {
    return Container(
      width: width,
      height: height,
      decoration: deco.copyWith(borderRadius: BorderRadius.circular(99)),
    );
  }

  Widget _cta(double s) {
    final h = 64 * s;
    return Padding(
      padding: EdgeInsets.fromLTRB(24 * s, 12 * s, 24 * s, 20 * s),
      child: Row(
        children: [
          // Detached circular "back" button on the far left.
          Container(
            width: h,
            height: h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.7),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              Icons.chevron_left,
              color: AppColors.slate400,
              size: 26 * s,
            ),
          ),
          SizedBox(width: 12 * s),
          // Main white pill: gradient action node pinned left, "Next" centered.
          Expanded(
            child: GestureDetector(
              onTap: onNext,
              child: Container(
                height: h,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(99),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 24,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Gradient action node housing the forward arrow.
                    Positioned(
                      left: 8 * s,
                      child: Container(
                        width: 48 * s,
                        height: 48 * s,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Color(0xFFE5A4FF), Color(0xFFFFB7D5)],
                          ),
                        ),
                        child: Icon(
                          Icons.chevron_right,
                          color: Colors.white,
                          size: 22 * s,
                        ),
                      ),
                    ),
                    // Centered interaction text label.
                    Text(
                      'Next',
                      style: TextStyle(
                        fontSize: 17 * s,
                        fontWeight: FontWeight.w600,
                        color: AppColors.ink,
                        letterSpacing: -0.2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
