import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/login_screen.dart';
import 'screens/register_screen.dart';
import 'screens/home_screen.dart';
import 'services/auth_service.dart';
import 'widgets/ui.dart';

void main() { runApp(const MidtermApp()); }

class MidtermApp extends StatelessWidget {
  const MidtermApp({super.key});
  @override
  Widget build(BuildContext context) {
    return AuthProvider(
      auth: AuthService.instance,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Midterm App',
        theme: AppTheme.theme,
        initialRoute: SplashScreen.routeName,
        routes: {
          SplashScreen.routeName: (_) => const SplashScreen(),
          WelcomeScreen.routeName: (_) => const WelcomeScreen(),
          LoginScreen.routeName: (_) => const LoginScreen(),
          RegisterScreen.routeName: (_) => const RegisterScreen(),
          HomeScreen.routeName: (_) => const HomeScreen(),
        },
      ),
    );
  }
}
