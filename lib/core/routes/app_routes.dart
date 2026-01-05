import 'package:flutter/material.dart';
import '../../features/order/orders_screen.dart';
import '../../features/login/login_screen.dart';
import '../../features/login/signup_screen.dart';
import '../../features/city/city_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/profile/profile_screen.dart';

class AppRoutes {
  static const login = '/login';
  static const signup = '/signup';
  static const home = '/home';
  static const city = '/city';
  static const booking = '/booking';
  static const profile = '/profile';
  static const orders = '/orders';


  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case city:
        return MaterialPageRoute(builder: (_) => const CityScreen());
      case orders:
        return MaterialPageRoute(builder: (_) => const OrdersScreen());
      
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text('No route defined'))),
        );
    }
  }
}
