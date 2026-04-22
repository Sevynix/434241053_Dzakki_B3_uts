import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../widgets/ticket_card.dart';
import '../../widgets/search_filter_bar.dart';

class MyTicketsScreen extends StatefulWidget {
  const MyTicketsScreen({super.key});
  @override
  State<MyTicketsScreen> createState() => _MyTicketsScreenState();
}

class _MyTicketsScreenState extends State<MyTicketsScreen> {
  final _searchCtrl = TextEditingController();
  String _filter = 'all';

  @override
  void dispose() { _searchCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final tickets = DummyData.userTickets.where((t) {
      if (_filter != 'all' && t.status != _filter) return false;
      if (_searchCtrl.text.isNotEmpty) {
        final q = _searchCtrl.text.toLowerCase();
        return t.ticketNumber.toLowerCase().contains(q) || t.problemDetail.toLowerCase().contains(q) || t.location.toLowerCase().contains(q);
      }
      return true;
    }).toList();

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('My Ticket', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.notification))],
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: Column(children: [
          SearchFilterBar(controller: _searchCtrl, onChanged: (_) => setState(() {}), onFilterTap: () => _showFilterSheet()),
          const SizedBox(height: 16),
          Expanded(child: ListView.builder(
            itemCount: tickets.length,
            itemBuilder: (ctx, i) => TicketCard(ticket: tickets[i], onTap: () => Navigator.pushNamed(context, AppRoutes.ticketDetail, arguments: tickets[i])),
          )),
        ]),
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet(context: context, shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) => Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisSize: MainAxisSize.min, children: [
        const Text('Filter by Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        const SizedBox(height: 16),
        ...['all', 'unsolved', 'on_process', 'finished'].map((s) => ListTile(
          leading: Icon(Icons.circle, size: 12, color: s == 'all' ? AppColors.primary : s == 'unsolved' ? AppColors.error : s == 'on_process' ? AppColors.warning : AppColors.success),
          title: Text(s == 'all' ? 'All' : s == 'on_process' ? 'On Process' : s[0].toUpperCase() + s.substring(1)),
          trailing: _filter == s ? const Icon(Icons.check, color: AppColors.primary) : null,
          onTap: () { setState(() => _filter = s); Navigator.pop(ctx); },
        )),
      ])));
  }
}
