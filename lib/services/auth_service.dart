import 'package:firebase_auth/firebase_auth.dart';
import 'dart:developer' as developer;

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// ===============================
  /// SIGN UP — Create a new user
  /// ===============================
  Future<User?> signUp(String email, String password) async {
    try {
      developer.log('🔥 [AuthService] signUp() called');
      developer.log('    Email sent to Firebase: "$email"');
      developer.log('    Password sent to Firebase: "$password" (length: ${password.length})');

      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      developer.log('✅ [AuthService] Sign-up successful for ${credential.user?.email}');
      return credential.user;
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred';
      if (e.code == 'email-already-in-use') {
        message = 'This email is already registered.';
      } else if (e.code == 'invalid-email') {
        message = 'The email address is not valid.';
      } else if (e.code == 'weak-password') {
        message = 'Password should be at least 6 characters.';
      }
      developer.log('❌ [AuthService] Sign-up error: $message');
      throw Exception(message);
    } catch (e) {
      developer.log('❌ [AuthService] Unknown sign-up error: $e');
      throw Exception('Something went wrong. Please try again.');
    }
  }

  /// ===============================
  /// SIGN IN — Log in existing user
  /// ===============================
  Future<User?> signIn(String email, String password) async {
    try {
      developer.log('🔥 [AuthService] signIn() called');
      developer.log('    Email: "$email" | Password length: ${password.length}');

      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      developer.log('✅ [AuthService] Sign-in successful: ${credential.user?.email}');
      return credential.user;
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Incorrect password.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address.';
      } else if (e.code == 'invalid-credential') {
        message = 'Invalid email or password combination.';
      }
      developer.log('❌ [AuthService] Sign-in error: $message');
      throw Exception(message);
    } catch (e) {
      developer.log('❌ [AuthService] Unknown sign-in error: $e');
      throw Exception('Something went wrong. Please try again.');
    }
  }

  /// ===============================
  /// PASSWORD RESET — Forgot Password screen
  /// ===============================
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
      developer.log('📧 Password reset email sent to $email');
    } on FirebaseAuthException catch (e) {
      String message = 'Something went wrong.';
      if (e.code == 'user-not-found') {
        message = 'No user found with that email.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address.';
      }
      developer.log('❌ [AuthService] Password reset error: $message');
      throw Exception(message);
    }
  }

  /// ===============================
  /// SIGN OUT
  /// ===============================
  Future<void> signOut() async {
    await _auth.signOut();
    developer.log('👋 User signed out');
  }

  /// ===============================
  /// OPTIONAL: Get current user
  /// ===============================
  User? get currentUser => _auth.currentUser;
}
