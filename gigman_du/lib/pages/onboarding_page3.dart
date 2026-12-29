import 'package:material_ui/material_ui.dart';

import 'login_page.dart';

const Color _blue = Color(0xFF346ED3);
const Color _orange = Color(0xFFF0963A);
const Color _grey = Color(0xFFE5E5E5);
const String _serif = 'Georgia';
const List<String> _serifFallback = ['Times New Roman', 'serif'];

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  TextStyle _style(double size, {Color color = Colors.black, double? height}) {
    return TextStyle(
      fontFamily: _serif,
      fontFamilyFallback: _serifFallback,
      fontSize: size,
      color: color,
      height: height,
    );
  }

  void _getStarted(BuildContext context) {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const SignInPage()));
  }

  void _skip(BuildContext context) {
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => const SignInPage()));
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: Colors.grey,
                    size: 26,
                  ),
                ),
                TextButton(
                  onPressed: () => _skip(context),
                  child: Text('Skip', style: _style(20, color: Colors.grey)),
                ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const Spacer(),
                    Container(
                      width: 260,
                      height: 260,
                      decoration: const BoxDecoration(
                        color: _blue,
                        shape: BoxShape.circle,
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Image.asset(
                        'assets/images/cuate2.png',
                        fit: BoxFit.contain,
                        errorBuilder: (_, error, _) {
                          debugPrint('Image error: $error');
                          return const Icon(
                            Icons.image_outlined,
                            color: Colors.white,
                            size: 64,
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 40),
                    Text(
                      'Find the job of\nyour dreams.',
                      textAlign: TextAlign.center,
                      style: _style(30, height: 1.3),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Discover jobs close to home and\n find the one that suits you best',
                      textAlign: TextAlign.center,
                      style: _style(14, color: const Color(0xFF878787)),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(24, 24, 24, 32 + bottomInset),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.white, Color(0xFF4A78C8)],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [_dot(_grey), _dot(_grey), _dot(_orange)],
                  ),
                  const SizedBox(height: 32),
                  SizedBox(
                    width: 160,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: () => _getStarted(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _blue,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Get started',
                        style: _style(18, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 12,
      height: 12,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
  }
}
