class LoginModel {
  final String email;
  final String password;

  LoginModel({required this.email, required this.password});

  Map<String, dynamic> toJson() => {
        'email': email.trim().toLowerCase(),
        'password': password,
      };

  static String? validateEmail(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[\w.+%]+@[A-Za-z0-9]+(\.[A-Za-z0-9]+)*\.[A-Za-z]{2,}$')
        .hasMatch(value);
    if (!ok) return 'Enter a valid email address';
    return null;
  }

  static String? validatePassword(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    if (value.contains(' ')) return 'Password cannot contain spaces';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }
}