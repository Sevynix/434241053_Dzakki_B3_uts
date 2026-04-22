class NotificationModel {
  final String id;
  final String title;
  final String type; // 'ticket_created', 'ticket_approved', 'update_available', 'new_ticket'
  final DateTime createdAt;
  final bool isRead;

  NotificationModel({
    required this.id,
    required this.title,
    required this.type,
    required this.createdAt,
    this.isRead = false,
  });
}
