import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../config/app_routes.dart';
import '../../data/dummy_data.dart';
import '../../models/ticket_model.dart';
import '../../widgets/status_badge.dart';

class TicketDetailScreen extends StatefulWidget {
  const TicketDetailScreen({super.key});

  @override
  State<TicketDetailScreen> createState() => _TicketDetailScreenState();
}

class _TicketDetailScreenState extends State<TicketDetailScreen> {
  late TicketModel ticket;
  
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    ticket = ModalRoute.of(context)?.settings.arguments as TicketModel? ?? 
        TicketModel(id: '', ticketNumber: '', fullName: '', location: '', problemDetail: '', status: '', createdAt: DateTime.now());
  }

  void _changeStatus(String newStatus) {
    setState(() {
      ticket = ticket.copyWith(status: newStatus);
      
      // Update in helpdesk tickets
      final helpdeskIndex = DummyData.helpdeskTickets.indexWhere((t) => t.id == ticket.id);
      if (helpdeskIndex != -1) {
        DummyData.helpdeskTickets[helpdeskIndex] = ticket;
      }
      
      // Update in user tickets if applicable
      final userIndex = DummyData.userTickets.indexWhere((t) => t.id == ticket.id);
      if (userIndex != -1) {
        DummyData.userTickets[userIndex] = ticket;
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Status changed to ${ticket.statusDisplay}'), backgroundColor: AppColors.primary),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isHelpdesk = DummyData.currentUser.role == 'helpdesk';
    
    if (ticket.id.isEmpty) return const Scaffold(body: Center(child: Text('No ticket data')));

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Ticket Detail', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.notifications_outlined, color: Colors.white), onPressed: () => Navigator.pushNamed(context, AppRoutes.notification))],
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          // Image placeholder
          Container(
            width: double.infinity, height: 200, margin: const EdgeInsets.fromLTRB(20, 20, 20, 0),
            decoration: BoxDecoration(color: AppColors.primarySurface, borderRadius: BorderRadius.circular(16), image: const DecorationImage(image: AssetImage('assets/images/meeting_room.jpg'), fit: BoxFit.cover, onError: null)),
            child: Center(child: Icon(Icons.image, size: 60, color: AppColors.primary.withValues(alpha: 0.3))),
          ),
          Padding(padding: const EdgeInsets.all(20), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Details', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 16),
            _detailRow(context, Icons.person_outline, 'Name', ticket.fullName),
            _detailRow(context, Icons.calendar_today_outlined, 'Date', _formatDate(ticket.createdAt)),
            _detailRow(context, Icons.location_on_outlined, 'Location', ticket.location),
            _detailRow(context, Icons.edit_note, 'Complain', ticket.problemDetail),
            const SizedBox(height: 8),
            if (isHelpdesk)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Change Status:', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: DropdownButton<String>(
                      value: ticket.status,
                      onChanged: (String? newStatus) {
                        if (newStatus != null) {
                          _changeStatus(newStatus);
                        }
                      },
                      items: ['unsolved', 'on_process', 'finished'].map<DropdownMenuItem<String>>((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            _getStatusDisplay(value),
                            style: TextStyle(
                              color: _getStatusColor(value),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            Row(children: [const Icon(Icons.info_outline, size: 18, color: AppColors.textSecondary), const SizedBox(width: 10), const Text('Current Status: ', style: TextStyle(fontSize: 13, color: AppColors.textSecondary)), StatusBadge(status: ticket.status)]),
            const SizedBox(height: 24),
            Row(children: [
              Expanded(child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.chat),
                style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('Start Chat', style: TextStyle(fontWeight: FontWeight.w600)),
              )),
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.ticketTracking, arguments: ticket),
                style: OutlinedButton.styleFrom(foregroundColor: AppColors.primary, side: const BorderSide(color: AppColors.primary), padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
                child: const Text('Track', style: TextStyle(fontWeight: FontWeight.w600)),
              )),
            ]),
          ])),
        ])),
      ),
    );
  }

  Widget _detailRow(BuildContext context, IconData icon, String label, String value) {
    return Padding(padding: const EdgeInsets.only(bottom: 14), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 18, color: AppColors.textSecondary),
      const SizedBox(width: 10),
      Text('$label:  ', style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
      Expanded(child: Text(value, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500))),
    ]));
  }

  String _formatDate(DateTime d) {
    final m = ['January','February','March','April','May','June','July','August','September','October','November','December'];
    return '${d.day} ${m[d.month-1]} ${d.year}';
  }

  String _getStatusDisplay(String status) {
    switch (status) {
      case 'on_process':
        return 'On Process';
      case 'finished':
        return 'Finished';
      case 'unsolved':
        return 'Unsolved';
      default:
        return status;
    }
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'unsolved':
        return Colors.red;
      case 'on_process':
        return Colors.orange;
      case 'finished':
        return Colors.green;
      default:
        return AppColors.textSecondary;
    }
  }
}
