import 'package:flutter/material.dart';
import '../theme.dart';

/// A faux iOS status bar (time + dynamic island + signal/wifi/battery)
/// that mirrors the reference mockup so the screens look pixel-accurate.
class FauxStatusBar extends StatelessWidget {
  const FauxStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(28, 14, 28, 0),
      child: SizedBox(
        height: 26,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '9:40 PM',
              style: poppins(
                size: 13,
                weight: FontWeight.w700,
                color: AppColors.slate800,
              ),
            ),
            const _StatusIcons(),
          ],
        ),
      ),
    );
  }
}

class _StatusIcons extends StatelessWidget {
  const _StatusIcons();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.signal_cellular_alt, size: 16, color: AppColors.slate800),
        const SizedBox(width: 5),
        Icon(Icons.wifi, size: 16, color: AppColors.slate800),
        const SizedBox(width: 5),
        Icon(Icons.battery_full, size: 20, color: AppColors.slate800),
      ],
    );
  }
}

/// The small rounded "home indicator" bar at the bottom of each screen.
class HomeIndicator extends StatelessWidget {
  const HomeIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 120,
      height: 4,
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: AppColors.ink.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(99),
      ),
    );
  }
}
