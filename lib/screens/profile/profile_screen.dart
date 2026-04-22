import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../main.dart';
import '../../widgets/bottom_nav_bar.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final int _navIndex = 3;

  void _onNavTap(int index) {
    switch (index) {
      case 0: Navigator.pushReplacementNamed(context, AppRoutes.userDashboard); break;
      case 1: Navigator.pushNamed(context, AppRoutes.createTicket); break;
      case 2: Navigator.pushNamed(context, AppRoutes.myTickets); break;
      case 3: break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final user = DummyData.currentUser;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Profile', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.notification))]),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(children: [
          CircleAvatar(radius: 40, backgroundColor: AppColors.primarySurface, child: const Icon(Icons.person, size: 40, color: AppColors.primary)),
          const SizedBox(height: 14),
          Text(user.name, style: Theme.of(context).textTheme.headlineSmall?.copyWith(color: AppColors.primary)),
          const SizedBox(height: 4),
          Text(user.email, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 32),
          Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: isDark ? AppColors.cardDark : Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.06), blurRadius: 12)]),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Setting', style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 16),
              InkWell(onTap: () => Navigator.pushNamed(context, AppRoutes.createPassword),
                child: Row(children: [
                  Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.lock_outline, color: AppColors.primary, size: 20)),
                  const SizedBox(width: 14),
                  const Expanded(child: Text('Change Password', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
                  const Icon(Icons.chevron_right, color: AppColors.textHint),
                ])),
              const Divider(height: 28),
              Row(children: [
                Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(10)), child: const Icon(Icons.wb_sunny_outlined, color: AppColors.primary, size: 20)),
                const SizedBox(width: 14),
                const Expanded(child: Text('Light Mode', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600))),
                Switch(value: !isDark, activeThumbColor: AppColors.primary, onChanged: (v) {
                  final appState = context.findAncestorStateOfType<MyAppState>();
                  appState?.toggleTheme();
                }),
              ]),
            ])),
          const SizedBox(height: 28),
          TextButton(
            onPressed: () => Navigator.pushNamedAndRemoveUntil(context, AppRoutes.login, (r) => false),
            child: const Text('Logout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.error)),
          ),
        ])),
      ),
      bottomNavigationBar: BottomNavBar(currentIndex: _navIndex, onTap: _onNavTap),
    );
  }
}
