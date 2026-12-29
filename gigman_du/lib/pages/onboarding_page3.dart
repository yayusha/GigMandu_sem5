import 'package:gigman_du/pages/login_page.dart';
import 'package:gigman_du/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

const Color _orange = Color(0xFFF0963A);

class OnboardingPage3 extends StatelessWidget {
  const OnboardingPage3({super.key});

  void _getStarted(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const SignInPage()),
    );
  }

  void _skip(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const SignInPage()),
    );
  }

  Widget _dot(Color color) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top navigation
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  icon: const Icon(
                    Icons.arrow_back,
                    color: AppColor.inactive,
                  ),
                ),
                TextButton(
                  onPressed: () => _skip(context),
                  child: const Text(
                    'Skip',
                    style: TextStyle(
                      fontSize: 18,
                      color: AppColor.inactive,
                    ),
                  ),
                ),
              ],
            ),

            // Main content
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32),
                child: Column(
                  children: [
                    const Spacer(),

                    // Illustration
                    Container(
                      width: 260,
                      height: 260,
                      decoration: const BoxDecoration(
                        color: AppColor.primary,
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

                    // Heading
                    const Text(
                      'Find the job of\nyour dreams.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        height: 1.3,
                      ),
                    ),

                    const SizedBox(height: 14),

                    // Description
                    const Text(
                      'Discover jobs close to home and\nfind the one that suits you best',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF878787),
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ),

            // Bottom section
            Container(
              width: double.infinity,
              padding: EdgeInsets.fromLTRB(
                24,
                24,
                24,
                32 + bottomInset,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    AppColor.background,
                    AppColor.primary,
                  ],
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Page indicators
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _dot(AppColor.disabledBorder),
                      _dot(AppColor.disabledBorder),
                      _dot(_orange),
                    ],
                  ),

                  const SizedBox(height: 32),

                  // Get Started button
                  SizedBox(
                    width: 160,
                    child: ElevatedButton(
                      onPressed: () => _getStarted(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primary,
                        foregroundColor: Colors.white,
                      ),
                      child: const Text(
                        'Get started',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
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
}
