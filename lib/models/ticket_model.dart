class TicketModel {
  final String id;
  final String ticketNumber;
  final String fullName;
  final String location;
  final String problemDetail;
  final String status; // 'unsolved', 'on_process', 'finished'
  final DateTime createdAt;
  final String? imageUrl;
  final String? assignedTo;

  TicketModel({
    required this.id,
    required this.ticketNumber,
    required this.fullName,
    required this.location,
    required this.problemDetail,
    required this.status,
    required this.createdAt,
    this.imageUrl,
    this.assignedTo,
  });

  TicketModel copyWith({
    String? id,
    String? ticketNumber,
    String? fullName,
    String? location,
    String? problemDetail,
    String? status,
    DateTime? createdAt,
    String? imageUrl,
    String? assignedTo,
  }) {
    return TicketModel(
      id: id ?? this.id,
      ticketNumber: ticketNumber ?? this.ticketNumber,
      fullName: fullName ?? this.fullName,
      location: location ?? this.location,
      problemDetail: problemDetail ?? this.problemDetail,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      imageUrl: imageUrl ?? this.imageUrl,
      assignedTo: assignedTo ?? this.assignedTo,
    );
  }

  String get statusDisplay {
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
}
