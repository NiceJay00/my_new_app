import 'package:flutter/material.dart';
// google_fonts usage lives in child widgets; not needed here
import 'package:my_new_app/navigation/app_routes.dart';
import 'widgets/splash_background.dart';
import 'widgets/splash_title_section.dart';
import 'widgets/splash_button_section.dart';
import 'splash_theme.dart';

class SplashScreenWidget extends StatefulWidget {
  const SplashScreenWidget({super.key});

  static const String routeName = 'splash-screen';
  static const String routePath = '/splashScreen';

  @override
  State<SplashScreenWidget> createState() => _SplashScreenWidgetState();
}

class _SplashScreenWidgetState extends State<SplashScreenWidget> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = SplashColors();

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.colorScheme.surface,
        body: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            const SplashBackground(),
            const Positioned(
              top: 63,
              left: 24,
              child: SplashTitleSection(),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(32, 0, 32, 20),
              child: SplashButtonSection(
                onStartPressed: () {
                      Navigator.pushNamed(context, AppRoutes.signIn);
                },
                colors: colors,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
