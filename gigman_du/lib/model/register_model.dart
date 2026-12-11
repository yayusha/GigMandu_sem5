class RegisterModel {
  final String fullName;
  final String email;
  final String password;
  final String confirmPassword;
  final bool agreedToTerms;

  const RegisterModel({
    this.fullName = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.agreedToTerms = false,
  });

  RegisterModel copyWith({
    String? fullName,
    String? email,
    String? password,
    String? confirmPassword,
    bool? agreedToTerms,
  }) {
    return RegisterModel(
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      agreedToTerms: agreedToTerms ?? this.agreedToTerms,
    );
  }

  // Only what the backend needs, confirmPassword stays on the device.
  Map<String, dynamic> toJson() => {
        'full_name': fullName,
        'email': email,
        'password': password,
      };

  factory RegisterModel.fromJson(Map<String, dynamic> json) => RegisterModel(
        fullName: json['full_name'] ?? '',
        email: json['email'] ?? '',
      );

  // Validators used by the form fields.
  static String? validateName(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your full name';
    if (v.trim().length < 3) return 'Name is too short';
    if (!RegExp(r"^[A-Za-z][A-Za-z .'-]*$").hasMatch(v.trim())) {
      return 'Use letters only';
    }
    return null;
  }

  static String? validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter your email';
    final ok = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v.trim());
    return ok ? null : 'Enter a valid email address';
  }

  static String? validatePassword(String? v) {
    if (v == null || v.isEmpty) return 'Please enter a password';
    if (v.length < 8) return 'Use at least 8 characters';
    if (!RegExp(r'[A-Za-z]').hasMatch(v) || !RegExp(r'\d').hasMatch(v)) {
      return 'Include at least one letter and one number';
    }
    return null;
  }

  static String? validateConfirm(String? v, String password) {
    if (v == null || v.isEmpty) return 'Please confirm your password';
    if (v != password) return 'Passwords do not match';
    return null;
  }
}
