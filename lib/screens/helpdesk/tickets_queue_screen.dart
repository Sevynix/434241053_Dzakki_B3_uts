import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../widgets/ticket_card.dart';
import '../../widgets/search_filter_bar.dart';

class TicketsQueueScreen extends StatefulWidget {
  const TicketsQueueScreen({super.key});
  @override
  State<TicketsQueueScreen> createState() => _TicketsQueueScreenState();
}

class _TicketsQueueScreenState extends State<TicketsQueueScreen> {
  final _searchCtrl = TextEditingController();
  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tickets = DummyData.helpdeskTickets.where((t) => t.status != 'finished').where((t) {
      if (_searchCtrl.text.isEmpty) return true;
      final q = _searchCtrl.text.toLowerCase();
      return t.ticketNumber.contains(q) || t.fullName.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Tickets Queue', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.notification))]),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: Column(children: [
          SearchFilterBar(controller: _searchCtrl, onChanged: (_) => setState(() {})),
          const SizedBox(height: 16),
          Expanded(child: ListView.builder(itemCount: tickets.length, itemBuilder: (ctx, i) => TicketCard(ticket: tickets[i], onTap: () => Navigator.pushNamed(context, AppRoutes.ticketDetail, arguments: tickets[i])))),
        ]),
      ),
    );
  }
}
