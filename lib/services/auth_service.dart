import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  /// ===============================
  /// SIGN UP — Create a new user
  /// ===============================
  Future<User?> signUp(String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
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
      throw Exception(message);
    } catch (e) {
      throw Exception('Something went wrong. Please try again.');
    }
  }

  /// ===============================
  /// SIGN IN — Log in existing user
  /// ===============================
  Future<User?> signIn(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return credential.user;
    } on FirebaseAuthException catch (e) {
      String message = 'An error occurred';
      if (e.code == 'user-not-found') {
        message = 'No user found for that email.';
      } else if (e.code == 'wrong-password') {
        message = 'Incorrect password.';
      } else if (e.code == 'invalid-email') {
        message = 'Invalid email address.';
      }
      throw Exception(message);
    }
  }

  /// ===============================
  /// PASSWORD RESET — Forgot Password screen
  /// ===============================
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        throw Exception('No user found with that email.');
      } else if (e.code == 'invalid-email') {
        throw Exception('Invalid email address.');
      } else {
        throw Exception('Something went wrong. Please try again.');
      }
    }
  }

  /// ===============================
  /// SIGN OUT
  /// ===============================
  Future<void> signOut() async {
    await _auth.signOut();
  }

  /// ===============================
  /// OPTIONAL: Get current user
  /// ===============================
  User? get currentUser => _auth.currentUser;
}
