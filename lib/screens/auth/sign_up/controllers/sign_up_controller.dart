import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_new_app/services/auth_service.dart';
import 'dart:developer' as developer;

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

  /// ✅ Form validity helper — enables button only when all fields valid
  bool get canSubmit {
    final email = emailController.text.trim();
    final pass = passwordController.text;
    final confirm = confirmPasswordController.text;
    return email.isNotEmpty && pass.isNotEmpty && confirm == pass;
  }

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

  // ==========================
  // VALIDATORS
  // ==========================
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

  // ==========================
  // SIGN-UP LOGIC
  // ==========================
  Future<void> registerUser(BuildContext context) async {
    // ✅ Validate before doing anything
    if (!formKey.currentState!.validate()) {
      developer.log('❌ Form validation failed.');
      return;
    }

    // ✅ Extra safeguard
    if (passwordController.text.trim() != confirmPasswordController.text.trim()) {
      developer.log('❌ Passwords do not match. Aborting signup.');
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Passwords do not match'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    _setLoading(true);
    final scaffoldMessenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);

    try {
      // 🪵 Debug logs to verify input values
      developer.log('📩 Email: "${emailController.text.trim()}"');
      developer.log(
        '🔑 Password: "${passwordController.text}" | length: ${passwordController.text.length}',
      );
      developer.log(
        '🔁 Confirm Password: "${confirmPasswordController.text}" | length: ${confirmPasswordController.text.length}',
      );

      // ✅ Call AuthService
      final user = await _authService.signUp(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (user != null) {
        scaffoldMessenger.showSnackBar(
          const SnackBar(
            content: Text('✅ Account created successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        await Future.delayed(const Duration(seconds: 1));
        navigator.pop(); // Return to sign-in screen
      }
    } on FirebaseAuthException catch (e) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('⚠️ ${e.message ?? "Authentication error"}'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } on Exception catch (e) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '⚠️ ')),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      _setLoading(false);
    }
  }
}
