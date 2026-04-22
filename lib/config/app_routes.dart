class AppRoutes {
  AppRoutes._();

  // ── Splash ──
  static const String splash = '/';

  // ── Auth ──
  static const String login = '/login';
  static const String register = '/register';
  static const String otp = '/otp';
  static const String forgotPassword = '/forgot-password';
  static const String createPassword = '/create-password';
  static const String success = '/success';

  // ── User ──
  static const String userDashboard = '/user-dashboard';
  static const String createTicket = '/create-ticket';
  static const String myTickets = '/my-tickets';
  static const String ticketDetail = '/ticket-detail';

  // ── Helpdesk ──
  static const String helpdeskDashboard = '/helpdesk-dashboard';
  static const String ticketsQueue = '/tickets-queue';
  static const String ticketHistory = '/ticket-history';
  static const String assignTicket = '/assign-ticket';

  // ── Shared ──
  static const String chat = '/chat';
  static const String notification = '/notification';
  static const String profile = '/profile';
  static const String ticketTracking = '/ticket-tracking';
}
