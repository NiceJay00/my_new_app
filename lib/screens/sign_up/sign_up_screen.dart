import 'package:flutter/material.dart';
import 'widgets/sign_up_header.dart';
import 'widgets/sign_up_form.dart';
import 'widgets/desktop_side_panel.dart';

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
        backgroundColor: theme.colorScheme.surface,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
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
        body: SafeArea(
          child: Row(
            children: [
              // Left main section
              Expanded(
                flex: 6,
                child: SingleChildScrollView(
                  child: Column(
                    children: const [
                      SignUpHeader(),
                      SignUpForm(),
                    ],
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
      ),
    );
  }
}
