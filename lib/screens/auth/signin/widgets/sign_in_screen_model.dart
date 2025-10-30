import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:my_new_app/services/auth_service.dart';
import 'dart:developer' as developer;

/// A model for managing the state and logic of the Sign-In screen.
class SignInScreenModel extends ChangeNotifier {
  /// Text editing controllers for form fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  /// Firebase auth service
  final _authService = AuthService();

  /// Form key to validate inputs
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  /// Loading indicator for sign-in process
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  /// Toggles the loading state
  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// ==============================
  /// Firebase SIGN-IN logic
  /// ==============================
  Future<void> signIn(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      developer.log('❌ Form validation failed.');
      return;
    }

    _setLoading(true);

    final scaffoldMessenger = ScaffoldMessenger.of(context);

    try {
      // 🪵 Debug logging
      developer.log('📩 Email (sign-in): "${emailController.text.trim()}"');
      developer.log('🔑 Password (sign-in): "${passwordController.text}" | length: ${passwordController.text.length}');

      // ✅ Authenticate with Firebase
      final user = await _authService.signIn(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if (user != null) {
        scaffoldMessenger.showSnackBar(
          const SnackBar(
            content: Text('✅ Signed in successfully!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 2),
          ),
        );

        // Navigate after login success
        Navigator.of(context).pushReplacementNamed('/home');
      }
    } on FirebaseAuthException catch (e) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('⚠️ ${e.message ?? "Authentication error"}'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } catch (e) {
      scaffoldMessenger.showSnackBar(
        SnackBar(
          content: Text('⚠️ ${e.toString()}'),
          backgroundColor: Colors.redAccent,
        ),
      );
    } finally {
      _setLoading(false);
    }
  }

  /// Clears text fields and other resources
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
