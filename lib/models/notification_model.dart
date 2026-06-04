class NotificationModel {
  final String id;
  final String title;
  final String type; 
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
