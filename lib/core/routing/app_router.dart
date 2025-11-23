import 'package:flutter/material.dart';
import 'package:metro_ticketing/features/home/home_screen.dart';
import 'package:metro_ticketing/features/payment/payment_screen.dart';
import 'package:metro_ticketing/features/wallet/wallet_screen.dart';
import 'package:metro_ticketing/features/trip_planner/presentation/pages/trip_planner_screen.dart';

import 'package:metro_ticketing/features/service_status/presentation/pages/service_status_screen.dart';
import 'package:metro_ticketing/features/subscriptions/presentation/pages/subscriptions_screen.dart';
import 'package:metro_ticketing/features/auth/presentation/pages/signup_screen.dart';
import 'package:metro_ticketing/features/auth/presentation/pages/login_screen.dart';
import 'package:metro_ticketing/features/splash/presentation/pages/splash_screen.dart';
import 'package:metro_ticketing/features/tickets/tickets_screen.dart';
import 'package:metro_ticketing/features/tickets/presentation/pages/buy_ticket_screen.dart';
import 'package:metro_ticketing/features/profile/presentation/pages/profile_screen.dart';
import 'package:metro_ticketing/features/nfc/nfc_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/revenue_dashboard_screen.dart';
import 'package:metro_ticketing/features/auth/presentation/pages/admin_login_screen.dart';
import 'package:metro_ticketing/features/admin/presentation/pages/admin_dashboard_screen.dart';
import 'package:metro_ticketing/features/onboarding/onboarding_screen.dart';

class AppRouter {
  static const String splash = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  static const String home = '/home';
  static const String nfc = '/nfc';
  static const String payment = '/payment';
  static const String wallet = '/wallet';
  static const String tripPlanner = '/trip_planner';
  static const String serviceStatus = '/service_status';
  static const String subscriptions = '/subscriptions';
  static const String tickets = '/tickets';
  static const String buyTicket = '/buy_ticket';
  static const String profile = '/profile';
  static const String revenueDashboard = '/revenue_dashboard';
  static const String adminLogin = '/admin_login';
  static const String onboarding = '/onboarding';
  static const String adminDashboard = '/admin_dashboard';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case onboarding:
        return MaterialPageRoute(builder: (_) => const OnboardingScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case signup:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case nfc:
        return MaterialPageRoute(builder: (_) => const NfcScreen());
      case payment:
        return MaterialPageRoute(builder: (_) => const PaymentScreen());
      case wallet:
        return MaterialPageRoute(builder: (_) => const WalletScreen());
      case tripPlanner:
        return MaterialPageRoute(builder: (_) => const TripPlannerScreen());
      case serviceStatus:
        return MaterialPageRoute(builder: (_) => const ServiceStatusScreen());
      case subscriptions:
        return MaterialPageRoute(builder: (_) => const SubscriptionsScreen());
      case tickets:
        return MaterialPageRoute(builder: (_) => const TicketsScreen());
      case buyTicket:
        return MaterialPageRoute(builder: (_) => const BuyTicketScreen());
      case profile:
        return MaterialPageRoute(builder: (_) => const ProfileScreen());
      case revenueDashboard:
        return MaterialPageRoute(builder: (_) => const RevenueDashboardScreen());
      case adminLogin:
        return MaterialPageRoute(builder: (_) => const AdminLoginScreen());
      case adminDashboard:
        return MaterialPageRoute(builder: (_) => const AdminDashboardScreen());
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('الصفحة غير موجودة')),
      ),
    );
  }
}
