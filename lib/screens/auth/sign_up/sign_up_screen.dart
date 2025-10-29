import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'widgets/sign_up_form.dart';
import 'widgets/desktop_side_panel.dart';
import 'package:my_new_app/components/backgrounds/particles_network_background.dart';
import 'package:provider/provider.dart';
import 'controllers/sign_up_controller.dart';



class SignUpWidget extends StatelessWidget {
  const SignUpWidget({super.key});

  static String routeName = 'sign-Up';
  static String routePath = '/signUp';

  bool _isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width > 768;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        // Prevent scaffold from resizing when keyboard appears so the
        // animated background stays anchored to the bottom.
        resizeToAvoidBottomInset: false,
        backgroundColor: theme.colorScheme.surface,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: Text(
            'Sign Up',
            style: GoogleFonts.interTight(
              fontSize: 36,
              fontWeight: FontWeight.w600,
              color: theme.colorScheme.onSurface,
            ),
          ),
          centerTitle: false,
          leading: Padding(
            padding: const EdgeInsetsDirectional.only(start: 12),
            child: IconButton(
              icon: Icon(
                Icons.arrow_back_rounded,
                color: theme.colorScheme.onSurface,
                size: 30,
              ),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ),
        body: Stack(
          children: [
            // Animated particles background anchored to bottom
            Align(
              alignment: Alignment.bottomCenter,
              child: SignInBackground(size: MediaQuery.of(context).size),
            ),
            SafeArea(
              child: Row(
                children: [
                  // Left main section
                  Expanded(
                    flex: 6,
                    child: SingleChildScrollView(
                      child: ChangeNotifierProvider(
                          create: (_) => SignUpController(),
                          child: const SignUpForm(),
                        ),
                    ),
                  ),
                  // Desktop gradient panel
                  if (_isDesktop(context))
                    const Expanded(
                      flex: 8,
                      child: DesktopSidePanel(),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
