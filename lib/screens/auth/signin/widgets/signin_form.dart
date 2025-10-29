import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/components/inputs/email_field.dart';
import 'package:my_new_app/components/inputs/password_input_field.dart';
import 'package:my_new_app/components/buttons/primary_button.dart';
import '../signin_theme.dart';
import 'signin_social_row.dart';
import 'signin_footer.dart';

class SignInForm extends StatelessWidget {
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final bool passwordVisible;
  final bool rememberMe;
  final VoidCallback onTogglePassword;
  final ValueChanged<bool?> onToggleRemember;
  final VoidCallback onForgotPassword;
  final VoidCallback onSignInPressed;
  final SignInColors colors;

  const SignInForm({
    super.key,
    required this.emailController,
    required this.passwordController,
    required this.passwordVisible,
    required this.rememberMe,
    required this.onTogglePassword,
    required this.onToggleRemember,
    required this.onForgotPassword,
    required this.onSignInPressed,
    required this.colors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 560,
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.fromLTRB(32, 42, 32, 24),
      child: SingleChildScrollView(
        child: Column(
          children: [
            EmailField(
              controller: emailController,
            ),
            const SizedBox(height: 16),
            PasswordInputField(
              controller: passwordController,
              obscure: !passwordVisible,
              suffixIcon: IconButton(
                icon: Icon(passwordVisible ? Icons.visibility : Icons.visibility_off),
                onPressed: onTogglePassword,
              ),
            ),
            const SizedBox(height: 16),
            _buildRememberForgotRow(context),
            SizedBox(
              width: 230,
              height: 44,
              child: PrimaryButton(
                label: 'Sign In Here',
                onPressed: onSignInPressed,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Or sign up with',
              style: GoogleFonts.inter(color: Colors.white),
            ),
            const SizedBox(height: 20),
            const SignInSocialRow(),
            const SizedBox(height: 20),
            const SignInFooter(),
          ],
        ),
      ),
    );
  }

  

  Widget _buildRememberForgotRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text('Remember me', style: GoogleFonts.inter(color: Colors.white)),
            Checkbox(
              value: rememberMe,
              onChanged: onToggleRemember,
              activeColor: Colors.orangeAccent,
            ),
          ],
        ),
        TextButton(
          onPressed: onForgotPassword,
          child: Text(
            'Forgot password?',
            style: GoogleFonts.inter(color: Colors.grey.shade300),
          ),
        ),
      ],
    );
  }
  
}


