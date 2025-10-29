import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/components/inputs/email_field.dart';
import 'package:my_new_app/components/inputs/password_input_field.dart';
import '../controllers/sign_up_controller.dart';
import 'sign_up_button.dart';
import 'sign_in_link.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final controller = SignUpController();
  bool _passwordVisible = false;
  bool _confirmVisible = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.black87,
        borderRadius: BorderRadius.circular(14),
      ),
      padding: const EdgeInsets.fromLTRB(32, 72, 32, 24),
      child: Form(
        key: controller.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Create an account',
              style: GoogleFonts.interTight(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.only(top: 12, bottom: 24),
              child: Text(
                'Let us get started by filling out the form below.',
                style: GoogleFonts.inter(
                  fontSize: 14,
                  color: Colors.white70,
                ),
              ),
            ),

            // Email
            EmailField(
              controller: controller.emailController,
              focusNode: controller.emailFocus,
              validator: controller.validateEmail,
            ),

            // Password
            PasswordInputField(
              controller: controller.passwordController,
              focusNode: controller.passwordFocus,
              obscure: !_passwordVisible,
              validator: controller.validatePassword,
              suffixIcon: IconButton(
                icon: Icon(
                  _passwordVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                onPressed: () =>
                    setState(() => _passwordVisible = !_passwordVisible),
              ),
            ),

            // Confirm password
            PasswordInputField(
              label: 'Confirm Password',
              controller: controller.confirmPasswordController,
              focusNode: controller.confirmPasswordFocus,
              obscure: !_confirmVisible,
              validator: controller.validateConfirmPassword,
              suffixIcon: IconButton(
                icon: Icon(
                  _confirmVisible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: theme.colorScheme.onSurfaceVariant,
                ),
                onPressed: () =>
                    setState(() => _confirmVisible = !_confirmVisible),
              ),
            ),

            const SizedBox(height: 26),
            SignUpButton(formKey: controller.formKey),
            const SizedBox(height: 34),
            const SignInLink(),
          ],
        ),
      ),
    );
  }

  // Text field implementation replaced by shared components in widgets/inputs
  
}
