import 'package:material_ui/material_ui.dart';

import '../model/register_model.dart';

const Color kGigBlue = Color(0xFF2F6FD6);
const Color kFieldGrey = Color(0xFFEBEBEB);

class RegisterWidget extends StatefulWidget {
  final void Function(RegisterModel data) onRegister;
  final bool isLoading;

  const RegisterWidget({
    super.key,
    required this.onRegister,
    this.isLoading = false,
  });

  @override
  State<RegisterWidget> createState() => _RegisterWidgetState();
}

class _RegisterWidgetState extends State<RegisterWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _hidePass = true;
  bool _hideConfirm = true;
  bool _agreed = false;
  bool _termsError = false;
  final _confirmKey = GlobalKey<FormFieldState>();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _submit() {
    final formOk = _formKey.currentState!.validate();
    setState(() => _termsError = !_agreed);
    if (!formOk || !_agreed) return;

    widget.onRegister(
      RegisterModel(
        fullName: _nameCtrl.text.trim(),
        email: _emailCtrl.text.trim(),
        password: _passCtrl.text,
        confirmPassword: _confirmCtrl.text,
        agreedToTerms: _agreed,
      ),
    );
  }

  TextStyle get _labelStyle => const TextStyle(
    fontFamily: 'Times New Roman',
    fontFamilyFallback: ['serif'],
    fontSize: 15,
    color: Colors.black,
  );

  InputDecoration _decoration({
    required String hint,
    required IconData icon,
    Widget? suffix,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(
        fontFamily: 'Times New Roman',
        fontFamilyFallback: ['serif'],
        fontSize: 13,
        color: Colors.black38,
      ),
      prefixIcon: Icon(icon, color: kGigBlue, size: 20),
      suffixIcon: suffix,
      filled: true,
      fillColor: kFieldGrey,
      contentPadding: const EdgeInsets.symmetric(vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }

  Widget _label(String text) => Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 6),
    child: Text(text, style: _labelStyle),
  );

  Widget _eye(bool hidden, VoidCallback onTap) => IconButton(
    icon: Icon(
      hidden ? Icons.visibility_off_outlined : Icons.visibility_outlined,
      size: 20,
      color: Colors.black87,
    ),
    onPressed: onTap,
  );

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label('Name'),
          TextFormField(
            controller: _nameCtrl,
            textInputAction: TextInputAction.next,
            validator: RegisterModel.validateName,
            decoration: _decoration(hint: 'Full Name', icon: Icons.person),
          ),
          _label('Email'),
          TextFormField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            validator: RegisterModel.validateEmail,
            decoration: _decoration(hint: 'Email Address', icon: Icons.email),
          ),
          _label('Password'),
          TextFormField(
            controller: _passCtrl,
            obscureText: _hidePass,
            textInputAction: TextInputAction.next,
            validator: RegisterModel.validatePassword,
            onChanged: (_) {
              // Re-check confirm field when the password changes
              if (_confirmCtrl.text.isNotEmpty) {
                _confirmKey.currentState?.validate();
              }
            },
            decoration: _decoration(
              hint: 'New Password',
              icon: Icons.vpn_key,
              suffix: _eye(
                _hidePass,
                () => setState(() => _hidePass = !_hidePass),
              ),
            ),
          ),
          _label('Confirm Password'),
          TextFormField(
            key: _confirmKey,
            controller: _confirmCtrl,
            obscureText: _hideConfirm,
            textInputAction: TextInputAction.done,
            validator: (v) => RegisterModel.validateConfirm(v, _passCtrl.text),
            decoration: _decoration(
              hint: 'Confirm Password',
              icon: Icons.lock,
              suffix: _eye(
                _hideConfirm,
                () => setState(() => _hideConfirm = !_hideConfirm),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              SizedBox(
                width: 24,
                height: 24,
                child: Checkbox(
                  value: _agreed,
                  activeColor: kGigBlue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                  onChanged: (v) => setState(() {
                    _agreed = v ?? false;
                    if (_agreed) _termsError = false;
                  }),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'I agree to the terms & conditions',
                style: const TextStyle(
                  fontFamily: 'Times New Roman',
                  fontFamilyFallback: ['serif'],
                  fontSize: 11,
                  color: Colors.black45,
                ),
              ),
            ],
          ),
          if (_termsError)
            const Padding(
              padding: EdgeInsets.only(top: 6, left: 4),
              child: Text(
                'Please accept the terms & conditions',
                style: TextStyle(color: Color(0xFFD32F2F), fontSize: 12),
              ),
            ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton(
              onPressed: widget.isLoading ? null : _submit,
              style: ElevatedButton.styleFrom(
                backgroundColor: kGigBlue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: widget.isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : Text(
                      'Register',
                      style: const TextStyle(
                        fontFamily: 'Times New Roman',
                        fontFamilyFallback: ['serif'],
                        fontSize: 17,
                      ),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}
