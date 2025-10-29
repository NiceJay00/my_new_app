import 'package:flutter/material.dart';
// google_fonts not used in this file; styles live in widgets
import 'widgets/back_button_desktop.dart';
import 'widgets/forgot_password_description.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:my_new_app/components/inputs/email_field.dart';

import 'widgets/send_link_button.dart';
import 'forgot_password_utils.dart';
import 'package:my_new_app/components/backgrounds/particles_network_background.dart';

class ForgotPasswordWidget extends StatefulWidget {
  const ForgotPasswordWidget({super.key});

  @override
  State<ForgotPasswordWidget> createState() => _ForgotPasswordWidgetState();
}

class _ForgotPasswordWidgetState extends State<ForgotPasswordWidget> {
  final _emailController = TextEditingController();
  final _emailFocusNode = FocusNode();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _emailFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      // Prevent scaffold from resizing when the keyboard appears so the
      // background animation stays anchored to the bottom.
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
        title: Text(
          'Forgot Password',
          style: GoogleFonts.interTight(
            color: theme.colorScheme.onSurface,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: false,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_rounded, color: theme.colorScheme.onSurface, size: 30),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Stack(
        children: [
          // Animated particles background anchored to bottom. Using Align
          // prevents the background from shifting when the keyboard opens.
          Align(
            alignment: Alignment.bottomCenter,
            child: SignInBackground(size: MediaQuery.of(context).size),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Container(
              constraints: const BoxConstraints(maxWidth: 570),
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (isDesktop(context)) const BackButtonDesktop(),
                      const ForgotPasswordDescription(),
                      EmailField(
                        controller: _emailController,
                        focusNode: _emailFocusNode,
                      ),
                      SendLinkButton(
                        onPressed: () {
                          if (_formKey.currentState!.validate()) {
                            showDialog<void>(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Link sent successfully'),
                                content: const Text('Check your email inbox.'),
                                actions: [
                                  TextButton(
                                    onPressed: () => Navigator.of(ctx).pop(),
                                    child: const Text('OK'),
                                  ),
                                ],
                              ),
                            );
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
