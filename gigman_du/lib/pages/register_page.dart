import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../model/register_model.dart';
import '../theme/app_color.dart';
import 'login_page.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _dob = TextEditingController();
  final _confirm = TextEditingController();
  bool _hidePassword = true;
  bool _hideConfirm = true;
  bool _agreed = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _phone.dispose();
    _dob.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _register() {
    if (!_formKey.currentState!.validate()) return;
    if (!_agreed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please accept the terms & conditions')),
      );
      return;
    }
    final data = RegisterModel(
      fullName: _name.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
      confirmPassword: _confirm.text,
      agreedToTerms: _agreed,
    );
    final body = {...data.toJson(), 'phone': _phone.text, 'dob': _dob.text};
    debugPrint(body.toString()); // Send this to your API
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Welcome, ${data.fullName}')));
  }

  Future<void> _pickDob() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2005),
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
    );
    if (picked == null || !mounted) return;
    _dob.text = picked.toIso8601String().split('T').first;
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
                  const SizedBox(height: 40),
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
                    'Register now',
                    style: TextStyle(fontSize: 42),
                  ),
                  const SizedBox(height: 20),
                  _label('Name'),
                  TextFormField(
                    controller: _name,
                    validator: RegisterModel.validateName,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: _decoration('Full Name', Icons.person),
                  ),
                  const SizedBox(height: 8),
                  _label('Email'),
                  TextFormField(
                    controller: _email,
                    validator: RegisterModel.validateEmail,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    keyboardType: TextInputType.emailAddress,
                    decoration: _decoration('Email Address', Icons.email),
                  ),
                  const SizedBox(height: 8),
                  _label('Phone Number'),
                  TextFormField(
                    controller: _phone,
                    validator: (v) => RegExp(r'^9\d{9}$').hasMatch(v ?? '')
                        ? null
                        : 'Enter a 10 digit mobile number',
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(10),
                    ],
                    decoration: _decoration('Phone Number', Icons.phone),
                  ),
                  const SizedBox(height: 8),
                  _label('Date of Birth'),
                  TextFormField(
                    controller: _dob,
                    readOnly: true,
                    onTap: _pickDob,
                    validator: (v) => v == null || v.isEmpty
                        ? 'Select your date of birth'
                        : null,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    decoration: _decoration('YYYY-MM-DD', Icons.calendar_today),
                  ),
                  const SizedBox(height: 8),
                  _label('Password'),
                  TextFormField(
                    controller: _password,
                    validator: RegisterModel.validatePassword,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: _hidePassword,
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
                  const SizedBox(height: 8),
                  _label('Confirm Password'),
                  TextFormField(
                    controller: _confirm,
                    validator: (v) =>
                        RegisterModel.validateConfirm(v, _password.text),
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    obscureText: _hideConfirm,
                    decoration: _decoration(
                      'Confirm Password',
                      Icons.lock,
                      suffix: IconButton(
                        icon: Icon(
                          _hideConfirm
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          size: 20,
                        ),
                        onPressed: () =>
                            setState(() => _hideConfirm = !_hideConfirm),
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      const SizedBox(width: 6),
                      SizedBox.square(
                        dimension: 18,
                        child: Checkbox(
                          value: _agreed,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                          onChanged: (v) =>
                              setState(() => _agreed = v ?? false),
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'I agree to the terms & conditions',
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColor.inactive,
                          ),
                        ),
                      ),
                    ],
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
                      onPressed: _register,
                      child: const Text(
                        'Register',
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
                          MaterialPageRoute(builder: (_) => const SignInPage()),
                        ),
                        child: const Text(
                          'Sign in',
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
