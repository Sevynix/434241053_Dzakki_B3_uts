import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'config/app_theme.dart';
import 'config/app_routes.dart';

// Screens
import 'screens/splash/splash_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';

import 'screens/auth/forgot_password_screen.dart';
import 'screens/auth/create_password_screen.dart';
import 'screens/auth/success_screen.dart';
import 'screens/user/user_dashboard_screen.dart';
import 'screens/user/create_ticket_screen.dart';
import 'screens/user/my_tickets_screen.dart';
import 'screens/user/ticket_detail_screen.dart';
import 'screens/helpdesk/helpdesk_dashboard_screen.dart';
import 'screens/helpdesk/tickets_queue_screen.dart';
import 'screens/helpdesk/ticket_history_screen.dart';
import 'screens/helpdesk/assign_ticket_screen.dart';
import 'screens/chat/chat_screen.dart';
import 'screens/notification/notification_screen.dart';
import 'screens/profile/profile_screen.dart';
import 'screens/tracking/ticket_tracking_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://wphprcqxoesnlxldeyoe.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6IndwaHByY3F4b2Vzbmx4bGRleW9lIiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODA1ODI2NTUsImV4cCI6MjA5NjE1ODY1NX0.y96jefMUs4fi_gjhVE2IymdkiGZYL8sit0xUZIWn5Kw',
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => MyAppState();
}

class MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'E-Ticket Helpdesk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: _themeMode,
      initialRoute: AppRoutes.splash,
      routes: {
        AppRoutes.splash: (_) => const SplashScreen(),
        AppRoutes.login: (_) => const LoginScreen(),
        AppRoutes.register: (_) => const RegisterScreen(),

        AppRoutes.forgotPassword: (_) => const ForgotPasswordScreen(),
        AppRoutes.createPassword: (_) => const CreatePasswordScreen(),
        AppRoutes.success: (_) => const SuccessScreen(),
        AppRoutes.userDashboard: (_) => const UserDashboardScreen(),
        AppRoutes.createTicket: (_) => const CreateTicketScreen(),
        AppRoutes.myTickets: (_) => const MyTicketsScreen(),
        AppRoutes.ticketDetail: (_) => const TicketDetailScreen(),
        AppRoutes.helpdeskDashboard: (_) => const HelpdeskDashboardScreen(),
        AppRoutes.ticketsQueue: (_) => const TicketsQueueScreen(),
        AppRoutes.ticketHistory: (_) => const TicketHistoryScreen(),
        AppRoutes.assignTicket: (_) => const AssignTicketScreen(),
        AppRoutes.chat: (_) => const ChatScreen(),
        AppRoutes.notification: (_) => const NotificationScreen(),
        AppRoutes.profile: (_) => const ProfileScreen(),
        AppRoutes.ticketTracking: (_) => const TicketTrackingScreen(),
      },
    );
  }
}
