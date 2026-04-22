import 'package:flutter/material.dart';
import '../config/app_colors.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  final bool isHelpdesk;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    this.isHelpdesk = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // User nav:     0=Home, 1=Create Ticket, 2=My Tickets, 3=Profile
    // Helpdesk nav: 0=Home, 1=Tickets Queue, 2=All History,  3=Profile
    final List<_NavItemData> items = isHelpdesk
        ? [
            _NavItemData(0, Icons.home_rounded, Icons.home_outlined, 'Home'),
            _NavItemData(1, Icons.confirmation_number, Icons.confirmation_number_outlined, 'Tickets Queue'),
            _NavItemData(2, Icons.history, Icons.history_outlined, 'All History'),
            _NavItemData(3, Icons.person, Icons.person_outline, 'Profile'),
          ]
        : [
            _NavItemData(0, Icons.home_rounded, Icons.home_outlined, 'Home'),
            _NavItemData(1, Icons.add_circle, Icons.add_circle_outline, 'Create Ticket'),
            _NavItemData(2, Icons.history, Icons.history_outlined, 'My Tickets'),
            _NavItemData(3, Icons.person, Icons.person_outline, 'Profile'),
          ];

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.surfaceDark : Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: SizedBox(
          height: 64,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: items
                .map((item) => _buildNavItem(item, context))
                .toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(_NavItemData item, BuildContext context) {
    final isActive = currentIndex == item.index;
    return InkWell(
      onTap: () => onTap(item.index),
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        width: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? item.activeIcon : item.inactiveIcon,
              size: 24,
              color: isActive ? AppColors.primary : AppColors.textHint,
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                color: isActive ? AppColors.primary : AppColors.textHint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItemData {
  final int index;
  final IconData activeIcon;
  final IconData inactiveIcon;
  final String label;
  const _NavItemData(this.index, this.activeIcon, this.inactiveIcon, this.label);
}
