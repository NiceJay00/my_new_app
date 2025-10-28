import 'package:flutter/material.dart';

/// A native Flutter model for managing the state and logic
/// of the Sign-In screen. Replaces FlutterFlowModel.
class SignInScreenModel extends ChangeNotifier {
  /// Text editing controllers for form fields
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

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

  /// Simulates a sign-in operation
  Future<void> signIn(BuildContext context) async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    _setLoading(true);

    // Simulate network request or Firebase authentication
    await Future.delayed(const Duration(seconds: 2));

    _setLoading(false);

    // Example navigation after login success
    Navigator.of(context).pushReplacementNamed('/home');
  }

  /// Clears text fields and other resources
  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
