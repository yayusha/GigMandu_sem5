import 'package:flutter/material.dart';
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

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  // How long the whole splash lasts, in seconds. Change this to speed up or slow down.
  static const double durationSeconds = 20;

  // The timings below were designed for a 4.2 second sequence.
  // They stretch automatically to fit durationSeconds.
  static const double _base = 4.2;

  late final AnimationController _ctrl;

  static const String _word = 'GiGMandu';

  late final Animation<double> _badgeScale;
  late final Animation<double> _badgeText;
  late final Animation<double> _lift;
  late final Animation<double> _wipe;
  late final Animation<double> _dotDrop;
  late final Animation<double> _dotFade;
  late final List<Animation<double>> _letterAnims;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: (durationSeconds * 1000).round()),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          Navigator.of(context).pushReplacement(
            PageRouteBuilder(
              transitionDuration: Duration.zero,
              pageBuilder: (_, __, ___) => const OnboardingPage(),
            ),
          );
        }
      });

    // Create the animations once here, not on every rebuild.
    _badgeScale = _seg(0.3, 1.0, Curves.easeOutBack);
    _badgeText = _seg(0.8, 1.2, Curves.easeOut);
    _lift = _seg(3.3, 4.0, Curves.easeInCubic);
    _wipe = _seg(3.4, 4.2, Curves.easeInOutCubic);
    _dotDrop = _seg(1.95, 2.55, Curves.bounceOut);
    _dotFade = _seg(1.95, 2.2, Curves.easeOut);
    _letterAnims = List.generate(_word.length, (i) {
      final start = 0.9 + i * 0.09;
      return _seg(start, start + 0.55, Curves.easeOutCubic);
    });

    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  // Builds an animation that runs between two moments (in seconds).
  Animation<double> _seg(double start, double end, Curve curve) {
    return CurvedAnimation(
      parent: _ctrl,
      curve: Interval(start / _base, end / _base, curve: curve),
    );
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
    final height = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: _ctrl,
        builder: (context, _) {
          return Stack(
            children: [
              // Logo group. It lifts and shrinks slightly before the wipe.
              Positioned.fill(
                child: Opacity(
                  opacity: 1 - _lift.value,
                  child: Transform.scale(
                    scale: 1 - 0.06 * _lift.value,
                    child: Center(
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _badge(_badgeScale.value, _badgeText.value),
                          const SizedBox(width: 14),
                          ..._letters(),
                          _dot(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              // Blue panel wiping up from the bottom.
              Positioned.fill(
                child: Transform.translate(
                  offset: Offset(0, height * (1 - _wipe.value)),
                  child: Container(color: kBlue),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _badge(double scale, double textOpacity) {
    return Transform.scale(
      scale: scale.clamp(0.0, 1.2),
      child: Container(
        width: 64,
        height: 58,
        decoration: const BoxDecoration(
          color: kBlue,
          shape: BoxShape.rectangle,
          borderRadius: BorderRadius.all(Radius.elliptical(32, 29)),
        ),
        alignment: Alignment.center,
        child: Opacity(
          opacity: textOpacity.clamp(0.0, 1.0),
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
        ),
      ),
    );
  }

  // Each letter rises and fades in, one after another.
  List<Widget> _letters() {
    final List<Widget> out = [];
    for (int i = 0; i < _word.length; i++) {
      final a = _letterAnims[i];
      final isBlue = i < 3; // "GiG" is blue, "Mandu" is black
      out.add(
        Opacity(
          opacity: a.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 22 * (1 - a.value)),
            child: Text(
              _word[i],
              style: _wordStyle.copyWith(color: isBlue ? kBlue : kInk),
            ),
          ),
        ),
      );
    }
    return out;
  }

  // The final dot drops in with a small bounce.
  Widget _dot() {
    final drop = _dotDrop;
    final fade = _dotFade;
    return Opacity(
      opacity: fade.value.clamp(0.0, 1.0),
      child: Transform.translate(
        offset: Offset(0, -40 * (1 - drop.value)),
        child: Text('.', style: _wordStyle.copyWith(color: kBlue)),
      ),
    );
  }
}