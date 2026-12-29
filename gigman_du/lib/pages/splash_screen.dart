import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'onboarding_page1.dart';

const Color kBlue = Color(0xFF346ED3);
const Color kInk = Color(0xFF0A0A0A);

// Built in serif fonts. Georgia exists on iOS, and Android falls back to its system serif.
const String kSerif = 'Georgia';
const List<String> kSerifFallback = ['Times New Roman', 'serif'];

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // How long the splash stays on screen before moving to onboarding.
  static const Duration _showFor = Duration(seconds: 5);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(_showFor, () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        PageRouteBuilder(
          transitionDuration: Duration.zero,
          pageBuilder: (_, _, _) => const OnboardingPage(),
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  TextStyle get _wordStyle => const TextStyle(
    fontFamily: kSerif,
    fontFamilyFallback: kSerifFallback,
    fontSize: 42,
    height: 1,
    color: kInk,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _badge(),
            const SizedBox(width: 14),
            Text.rich(
              TextSpan(
                style: _wordStyle,
                children: const [
                  TextSpan(
                    text: 'GiG',
                    style: TextStyle(color: kBlue),
                  ),
                  TextSpan(text: 'Mandu'),
                  TextSpan(
                    text: '.',
                    style: TextStyle(color: kBlue),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _badge() {
    return Container(
      width: 64,
      height: 58,
      decoration: const BoxDecoration(
        color: kBlue,
        borderRadius: BorderRadius.all(Radius.elliptical(32, 29)),
      ),
      alignment: Alignment.center,
      child: const Text(
        'GM.',
        style: TextStyle(
          fontFamily: kSerif,
          fontFamilyFallback: kSerifFallback,
          fontSize: 19,
          color: Colors.white,
          letterSpacing: 0.2,
        ),
      ),
    );
  }
}
