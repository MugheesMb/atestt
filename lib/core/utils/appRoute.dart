import 'package:flutter/material.dart';
import 'package:scranwheel/Splash_Screen.dart';
import 'package:scranwheel/presentation/widgets/wheel_spin.dart';

class AppRoutes {
  static const splash = '/';
  static const login = '/login';
  static const signup = '/signup';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
  static const about = '/about';
  static const help = '/help';
  static const privacy = '/privacy';
  static const foodwheel = '/food-wheel';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      // case login:
      //   return MaterialPageRoute(builder: (_) => const LoginScreen());
      case foodwheel:
        return MaterialPageRoute(builder: (_) => const FoodWheelScreen());

      // case signup:
      //   return MaterialPageRoute(builder: (_) => const SignupScreen());

      // case forgotPassword:
      //   return MaterialPageRoute(builder: (_) => const ForgotPasswordScreen());

      // case about:
      //   return MaterialPageRoute(builder: (_) => const AboutScreen());

      // case help:
      //   return MaterialPageRoute(builder: (_) => const HelpScreen());

      // case privacy:
      //   return MaterialPageRoute(builder: (_) => const PrivacyPolicyScreen());

      // //case home:
      // case home:
      //   return MaterialPageRoute(builder: (_) => const Navbar());

      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}
