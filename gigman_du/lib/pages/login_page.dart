import 'package:material_ui/material_ui.dart';

import '../model/login_model.dart';
import '../theme/app_color.dart';
import 'dashboard_page.dart';
import 'register_page.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hidePassword = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    final data = LoginModel(email: _email.text, password: _password.text);
    debugPrint(data.toJson().toString()); // Send this to your API
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardPage()),
    );
  }

  InputDecoration _decoration(String hint, IconData icon, {Widget? suffix}) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: BorderSide.none,
    );
    const iconBox = BoxConstraints(minWidth: 46, minHeight: 44);
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(fontSize: 15, color: AppColor.hint),
      isDense: true,
      contentPadding: const EdgeInsets.symmetric(vertical: 13),
      prefixIcon: Icon(icon, color: AppColor.primary, size: 20),
      prefixIconConstraints: iconBox,
      suffixIcon: suffix,
      suffixIconConstraints: iconBox,
      filled: true,
      fillColor: AppColor.fieldFill,
      border: border,
      enabledBorder: border,
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(text, style: const TextStyle(fontSize: 18)),
  );

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Theme(
      data: theme.copyWith(
        textTheme: theme.textTheme.apply(fontFamily: 'Inter'),
      ),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 80),
                  const Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: AppColor.primary,
                        child: Text(
                          'GM.',
                          style: TextStyle(fontSize: 19, color: Colors.white),
                        ),
                      ),
                      SizedBox(width: 16),
                      Text.rich(
                        TextSpan(
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 30,
                            color: Colors.black,
                          ),
                          children: [
                            TextSpan(
                              text: 'GiG',
                              style: TextStyle(color: AppColor.primary),
                            ),
                            TextSpan(text: 'Mandu'),
                            TextSpan(
                              text: '.',
                              style: TextStyle(color: AppColor.primary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),
                  const Text(
                    'Welcome back',
                    style: TextStyle(fontSize: 42),
                  ),
                  const SizedBox(height: 34),
                  _label('Email'),
                  TextFormField(
                    controller: _email,
                    validator: LoginModel.validateEmail,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _decoration('Email Address', Icons.email),
                  ),
                  const SizedBox(height: 22),
                  _label('Password'),
                  TextFormField(
                    controller: _password,
                    validator: LoginModel.validatePassword,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: _hidePassword,
                    onFieldSubmitted: (_) => _login(),
                    decoration: _decoration(
                      'New Password',
                      Icons.vpn_key,
                      suffix: IconButton(
                        icon: Icon(
                          _hidePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _hidePassword = !_hidePassword),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Forgot Password?',
                    textAlign: TextAlign.right,
                    style: TextStyle(fontSize: 15, color: AppColor.inactive),
                  ),
                  const SizedBox(height: 22),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      onPressed: _login,
                      child: const Text(
                        'Login',
                        style: TextStyle(fontSize: 22),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Wrap(
                    alignment: WrapAlignment.center,
                    children: [
                      const Text(
                        "Don't have an account?",
                        style: TextStyle(
                          fontSize: 18,
                          color: AppColor.inactive,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(builder: (_) => const SignUpPage()),
                        ),
                        child: const Text(
                          'Sign up',
                          style: TextStyle(
                            fontSize: 18,
                            color: AppColor.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
