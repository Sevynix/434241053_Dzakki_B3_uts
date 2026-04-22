import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../widgets/notification_card.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final notifications = DummyData.userNotifications;
    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Notification', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), centerTitle: true),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: notifications.isEmpty
            ? const Center(child: Text('No notifications'))
            : ListView.builder(itemCount: notifications.length, itemBuilder: (ctx, i) => NotificationCard(notification: notifications[i])),
      ),
    );
  }
}
