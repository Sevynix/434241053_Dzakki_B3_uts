import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../widgets/bottom_nav_bar.dart';

class UserDashboardScreen extends StatefulWidget {
  const UserDashboardScreen({super.key});
  @override
  State<UserDashboardScreen> createState() => _UserDashboardScreenState();
}

class _UserDashboardScreenState extends State<UserDashboardScreen> {
  final int _navIndex = 0;

  void _onNavTap(int index) {
    switch (index) {
      case 0: break;
      case 1: Navigator.pushNamed(context, AppRoutes.createTicket); break;
      case 2: Navigator.pushNamed(context, AppRoutes.myTickets); break;
      case 3: Navigator.pushNamed(context, AppRoutes.profile); break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = DummyData.currentUser;
    final queueCount = DummyData.userTickets.where((t) => t.status != 'finished').length;
    final totalTickets = DummyData.userTickets.length;

    return Scaffold(
      body: Stack(children: [
        // Purple background top
        Container(height: 280, decoration: const BoxDecoration(gradient: AppColors.splashGradient)),
        // Decorative circles
        Positioned(top: -30, right: -30, child: Container(width: 120, height: 120, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.06)))),
        Positioned(top: 60, right: 40, child: Container(width: 16, height: 16, decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.15)))),
        Positioned(bottom: 0, left: 0, right: 0, top: 240, child: Container(decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))))),

        SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // Top bar
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('☀ GOOD MORNING', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Colors.white.withValues(alpha: 0.8), letterSpacing: 1)),
                  const SizedBox(height: 4),
                  Text(user.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: Colors.white)),
                ]),
                Row(children: [
                  IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.notification)),
                  const SizedBox(width: 4),
                  CircleAvatar(radius: 22, backgroundColor: Colors.white.withValues(alpha: 0.2), child: const Icon(Icons.person, color: Colors.white)),
                ]),
              ]),
              const SizedBox(height: 20),

              // Queue ticket banner
              Container(
                width: double.infinity, padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.secondary, borderRadius: BorderRadius.circular(16)),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('QUEUE TICKET REMAINING', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.5, color: AppColors.textPrimary.withValues(alpha: 0.7))),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(Icons.email_outlined, size: 18, color: AppColors.textPrimary),
                      const SizedBox(width: 6),
                      Text('$queueCount ticket in queue', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
                    ]),
                  ])),
                ]),
              ),
              const SizedBox(height: 20),

              // Featured card
              Container(
                width: double.infinity, padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(color: isDark ? AppColors.cardDark : Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12, offset: const Offset(0,4))]),
                child: Column(children: [
                  Text('FEATURED', style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 1, color: AppColors.textSecondary)),
                  const SizedBox(height: 12),
                  Row(children: [
                    CircleAvatar(radius: 24, backgroundColor: AppColors.primarySurface, child: const Icon(Icons.support_agent, color: AppColors.primary)),
                    const SizedBox(width: 14),
                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      const Text("Need Helpdesk Assistant?\nYou're One Step Away", style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                    ])),
                  ]),
                  const SizedBox(height: 16),
                  SizedBox(width: double.infinity, child: OutlinedButton.icon(
                    onPressed: () => Navigator.pushNamed(context, AppRoutes.createTicket),
                    icon: const Icon(Icons.add_circle_outline, size: 18),
                    label: const Text('Create Ticket'),
                    style: OutlinedButton.styleFrom(foregroundColor: AppColors.textPrimary, side: const BorderSide(color: AppColors.dividerLight), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), padding: const EdgeInsets.symmetric(vertical: 12)),
                  )),
                ]),
              ),
              const SizedBox(height: 20),

              // Stats card
              Container(
                width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 28),
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0,6))]),
                child: Column(children: [
                  const Text('You Have Created', style: TextStyle(fontSize: 13, color: Colors.white70, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 6),
                  Text('$totalTickets', style: const TextStyle(fontSize: 40, fontWeight: FontWeight.w800, color: Colors.white)),
                  const Text('Tickets', style: TextStyle(fontSize: 15, color: Colors.white70, fontWeight: FontWeight.w500)),
                ]),
              ),
            ]),
          ),
        ),
      ]),
      bottomNavigationBar: BottomNavBar(currentIndex: _navIndex, onTap: _onNavTap),
    );
  }
}
