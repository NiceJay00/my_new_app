import 'package:flutter/material.dart';
import 'package:my_new_app/navigation/app_routes.dart';
import 'signin_theme.dart';
import 'package:my_new_app/components/backgrounds/particles_network_background.dart';
import 'widgets/signin_header.dart';
import 'widgets/signin_form.dart';

class SigninWidget extends StatefulWidget {
  const SigninWidget({super.key});

  @override
  State<SigninWidget> createState() => _SigninWidgetState();
}

class _SigninWidgetState extends State<SigninWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool _passwordVisible = false;
  bool _rememberMe = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.of(context).size;
    final colors = SignInColors();

    return Scaffold(
      // Keep the sign-in form anchored to the bottom and avoid the scaffold
      // resizing when the keyboard appears. This prevents the form from
      // shifting upward when the user focuses a text field.
      resizeToAvoidBottomInset: false,
      backgroundColor: theme.colorScheme.surface,
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: Stack(
          children: [
            SignInBackground(size: size),
            Align(
              alignment: Alignment.bottomCenter,
              child: SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: SignInForm(
                    emailController: _emailController,
                    passwordController: _passwordController,
                    passwordVisible: _passwordVisible,
                    rememberMe: _rememberMe,
                    onTogglePassword: () {
                      setState(() => _passwordVisible = !_passwordVisible);
                    },
                    onToggleRemember: (value) {
                      setState(() => _rememberMe = value!);
                    },
                    onForgotPassword: () {
                      Navigator.pushNamed(context, AppRoutes.forgotPassword);
                    },
                    onSignInPressed: () {
                      debugPrint('Sign In pressed');
                    },
                    colors: colors,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: const SignInHeader(),
            ),
          ],
        ),
      ),
    );
  }
}
