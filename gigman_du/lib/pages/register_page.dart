import 'package:material_ui/material_ui.dart';

import '../model/register_model.dart';
import '../widgets/register_widget.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  bool _loading = false;

  Future<void> _handleRegister(RegisterModel data) async {
    setState(() => _loading = true);
    // TODO: call your API or Firebase here using data.toJson()
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _loading = false);
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('Welcome, ${data.fullName}')));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              _logo(),
              const SizedBox(height: 24),
              Text(
                'Register now',
                style: const TextStyle(
                  fontFamily: 'Times New Roman',
                  fontFamilyFallback: ['serif'],
                  fontSize: 34,
                  color: Colors.black,
                ),
              ),
              RegisterWidget(onRegister: _handleRegister, isLoading: _loading),
              const SizedBox(height: 28),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Don't have an account?",
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontFamilyFallback: ['serif'],
                        fontSize: 16,
                        color: Colors.black38,
                      ),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SignInPage()),
                      ),
                      child: Text(
                        'Sign in',
                        style: const TextStyle(
                          fontFamily: 'Times New Roman',
                          fontFamilyFallback: ['serif'],
                          fontSize: 16,
                          color: kGigBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _logo() {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: kGigBlue,
            shape: BoxShape.circle,
          ),
          child: Text(
            'GM.',
            style: const TextStyle(
              fontFamily: 'Times New Roman',
              fontFamilyFallback: ['serif'],
              color: Colors.white,
              fontSize: 15,
            ),
          ),
        ),
        const SizedBox(width: 14),
        RichText(
          text: TextSpan(
            style: const TextStyle(
              fontFamily: 'Times New Roman',
              fontFamilyFallback: ['serif'],
              fontSize: 26,
              color: Colors.black,
            ),
            children: const [
              TextSpan(
                text: 'GiG',
                style: TextStyle(color: kGigBlue),
              ),
              TextSpan(text: 'Mandu'),
              TextSpan(
                text: '.',
                style: TextStyle(color: kGigBlue),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
