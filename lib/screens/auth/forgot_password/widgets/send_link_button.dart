import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/services/auth_service.dart';

class SendLinkButton extends StatelessWidget {
  final TextEditingController emailController;
  final GlobalKey<FormState> formKey;

  const SendLinkButton({
    super.key,
    required this.emailController,
    required this.formKey,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Align(
      alignment: Alignment.center,
      child: Padding(
        padding: const EdgeInsets.only(top: 24),
        child: ElevatedButton(
          onPressed: () async {
            if (!formKey.currentState!.validate()) return;

            final email = emailController.text.trim();
            final messenger = ScaffoldMessenger.of(context);

            try {
              await AuthService().sendPasswordResetEmail(email);

              // ✅ guard context usage after await
              if (!context.mounted) return;

              messenger.showSnackBar(
                const SnackBar(
                  content: Text('Password reset link sent! Check your inbox.'),
                ),
              );

              Navigator.of(context).pop(); // Optional: go back to Sign In
            } catch (e) {
              if (!context.mounted) return;
              messenger.showSnackBar(
                SnackBar(content: Text(e.toString())),
              );
            }
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: theme.colorScheme.secondaryContainer,
            foregroundColor: theme.colorScheme.onSurface,
            minimumSize: const Size(270, 50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: Text(
            'Send Link',
            style: GoogleFonts.interTight(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
