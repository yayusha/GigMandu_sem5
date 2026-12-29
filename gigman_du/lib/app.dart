import 'package:gigman_du/pages/splash_screen.dart';
import 'package:gigman_du/theme/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: getApplicationThemeData(),
      home: const SplashScreen(),
    );
  }
}
