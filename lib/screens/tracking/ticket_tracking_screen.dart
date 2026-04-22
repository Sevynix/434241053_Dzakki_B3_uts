import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../models/ticket_model.dart';
import '../../widgets/tracking_timeline.dart';
import '../../widgets/status_badge.dart';

class TicketTrackingScreen extends StatelessWidget {
  const TicketTrackingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ticket = ModalRoute.of(context)?.settings.arguments as TicketModel?;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: const Text('Track Ticket', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)), centerTitle: true),
      body: Container(
        margin: const EdgeInsets.only(top: 12),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: SingleChildScrollView(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (ticket != null) ...[
            Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: isDark ? AppColors.cardDark : AppColors.primarySurface, borderRadius: BorderRadius.circular(16)),
              child: Row(children: [
                const Icon(Icons.confirmation_number, color: AppColors.primary, size: 32),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Ticket #${ticket.ticketNumber}', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: AppColors.primary)),
                  const SizedBox(height: 4),
                  Text(ticket.problemDetail, style: Theme.of(context).textTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
                ])),
                StatusBadge(status: ticket.status),
              ])),
            const SizedBox(height: 28),
          ],
          Text('Tracking Progress', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 20),
          TrackingTimeline(steps: DummyData.trackingSteps),
        ])),
      ),
    );
  }
}
