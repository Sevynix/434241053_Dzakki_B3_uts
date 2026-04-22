import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../models/ticket_model.dart';
import '../../widgets/primary_button.dart';

class AssignTicketScreen extends StatefulWidget {
  const AssignTicketScreen({super.key});
  @override
  State<AssignTicketScreen> createState() => _AssignTicketScreenState();
}

class _AssignTicketScreenState extends State<AssignTicketScreen> {
  String? _selectedStaffId;

  @override
  Widget build(BuildContext context) {
    final ticket = ModalRoute.of(context)?.settings.arguments as TicketModel?;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Assign Ticket', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), centerTitle: true),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (ticket != null) ...[
            Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: isDark ? AppColors.cardDark : AppColors.primarySurface, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                const Icon(Icons.confirmation_number, color: AppColors.primary, size: 32),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Ticket #${ticket.ticketNumber}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.primary)),
                  Text(ticket.problemDetail, style: Theme.of(context).textTheme.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis),
                ])),
              ])),
            const SizedBox(height: 24),
          ],
          Text('Select Helpdesk Staff', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 16),
          ...DummyData.helpdeskStaff.map((staff) => Container(
            margin: const EdgeInsets.only(bottom: 10),
            decoration: BoxDecoration(
              color: _selectedStaffId == staff.id ? AppColors.primarySurface : (isDark ? AppColors.cardDark : Colors.white),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _selectedStaffId == staff.id ? AppColors.primary : AppColors.dividerLight, width: _selectedStaffId == staff.id ? 2 : 1),
            ),
            child: ListTile(
              leading: CircleAvatar(backgroundColor: AppColors.primarySurface, child: const Icon(Icons.person, color: AppColors.primary)),
              title: Text(staff.name, style: const TextStyle(fontWeight: FontWeight.w600)),
              subtitle: Text(staff.email, style: Theme.of(context).textTheme.bodySmall),
              trailing: _selectedStaffId == staff.id ? const Icon(Icons.check_circle, color: AppColors.primary) : null,
              onTap: () => setState(() => _selectedStaffId = staff.id),
            ),
          )),
          const Spacer(),
          PrimaryButton(text: 'Assign', onPressed: _selectedStaffId == null ? () {} : () {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Ticket assigned successfully!'), backgroundColor: AppColors.success));
            Navigator.pop(context);
          }),
        ]),
      ),
    );
  }
}
