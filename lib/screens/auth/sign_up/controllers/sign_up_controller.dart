import 'package:flutter/material.dart';
import 'package:my_new_app/services/auth_service.dart';

class SignUpController extends ChangeNotifier {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final emailFocus = FocusNode();
  final passwordFocus = FocusNode();
  final confirmPasswordFocus = FocusNode();

  final formKey = GlobalKey<FormState>();
  final _authService = AuthService();

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    emailFocus.dispose();
    passwordFocus.dispose();
    confirmPasswordFocus.dispose();
    super.dispose();
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your email';
    if (!value.contains('@')) return 'Please enter a valid email';
    return null;
  }

  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Please enter your password';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Please confirm your password';
    if (value != passwordController.text) return 'Passwords do not match';
    return null;
  }

  /// 🚀 Register a user using Firebase Authentication
  Future<void> registerUser(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;

    _setLoading(true);

    // ✅ Grab messenger early (before await)
    final messenger = ScaffoldMessenger.of(context);

    try {
      final user = await _authService.signUp(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      // ✅ Guard against unmounted context
      if (!context.mounted) return;

      if (user != null) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Account created successfully!')),
        );
        Navigator.pop(context); // Return to sign-in page
      }
    } on Exception catch (e) {
      if (!context.mounted) return;

      messenger.showSnackBar(
        SnackBar(content: Text(e.toString().replaceFirst('Exception: ', ''))),
      );
    } finally {
      _setLoading(false);
    }
  }
}
