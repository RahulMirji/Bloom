import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme.dart';
import 'screens/onboarding_screen.dart';
import 'screens/brush_care_screen.dart';
import 'screens/clean_progress_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Hide the real status bar so our faux one matches the mockup exactly.
  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.bottom],
  );
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  runApp(const OrallyApp());
}

class OrallyApp extends StatelessWidget {
  const OrallyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Orally',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.white,
        fontFamily: kFontFamily,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.violet),
      ),
      home: const RootFlow(),
    );
  }
}

/// Hosts the three screens and lets the user move between them
/// via the on-screen buttons or by swiping.
class RootFlow extends StatefulWidget {
  const RootFlow({super.key});

  @override
  State<RootFlow> createState() => _RootFlowState();
}

class _RootFlowState extends State<RootFlow> {
  final _controller = PageController();

  void _goTo(int page) {
    _controller.animateToPage(
      page,
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _controller,
        physics: const ClampingScrollPhysics(),
        children: [
          OnboardingScreen(onNext: () => _goTo(1)),
          BrushCareScreen(onNext: () => _goTo(2)),
          CleanProgressScreen(onPrev: () => _goTo(1)),
        ],
      ),
    );
  }
}
