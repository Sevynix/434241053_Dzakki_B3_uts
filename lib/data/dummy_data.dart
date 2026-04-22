import '../models/user_model.dart';
import '../models/ticket_model.dart';
import '../models/message_model.dart';
import '../models/notification_model.dart';

class DummyData {
  DummyData._();

  // ── Current Users ──
  static UserModel currentUser = UserModel(
    id: 'u1',
    name: 'Ayumi Cass',
    email: 'AyumiCass@gmail.com',
    role: 'user',
  );

  static final UserModel helpdeskUser = UserModel(
    id: 'h1',
    name: 'Jeremy Hudson',
    email: 'JeremyHudson@gmail.com',
    role: 'helpdesk',
  );

  // ── Helpdesk Staff List ──
  static final List<UserModel> helpdeskStaff = [
    UserModel(id: 'h1', name: 'Jeremy Hudson', email: 'jeremy@mail.com', role: 'helpdesk'),
    UserModel(id: 'h2', name: 'Sarah Chen', email: 'sarah@mail.com', role: 'helpdesk'),
    UserModel(id: 'h3', name: 'Ahmad Rizky', email: 'ahmad@mail.com', role: 'helpdesk'),
  ];

  // ── All Users (for login validation) ──
  static final List<UserModel> allUsers = [
    UserModel(
      id: 'u1',
      name: 'Ayumi Cass',
      email: 'AyumiCass@gmail.com',
      role: 'user',
    ),
    UserModel(
      id: 'h1',
      name: 'Jeremy Hudson',
      email: 'JeremyHudson@gmail.com',
      role: 'helpdesk',
    ),
  ];

  // ── User Tickets ──
  static final List<TicketModel> userTickets = [
    TicketModel(
      id: 't1',
      ticketNumber: '0023',
      fullName: 'Ayumi Cass',
      location: 'Library',
      problemDetail: 'AC not working',
      status: 'unsolved',
      createdAt: DateTime(2026, 3, 21),
      imageUrl: 'meeting_room',
    ),
    TicketModel(
      id: 't2',
      ticketNumber: '0022',
      fullName: 'Ayumi Cass',
      location: 'Lab Computer',
      problemDetail: 'Printer not responding to print commands',
      status: 'on_process',
      createdAt: DateTime(2026, 1, 15),
      imageUrl: 'meeting_room',
    ),
    TicketModel(
      id: 't3',
      ticketNumber: '0021',
      fullName: 'Ayumi Cass',
      location: 'Office Room 3B',
      problemDetail: 'Network connection keeps dropping',
      status: 'finished',
      createdAt: DateTime(2025, 12, 5),
      imageUrl: 'meeting_room',
    ),
  ];

  // ── Helpdesk Queue Tickets ──
  static final List<TicketModel> helpdeskTickets = [
    TicketModel(
      id: 't4',
      ticketNumber: '0023',
      fullName: 'Ayumi Cass',
      location: 'Library',
      problemDetail: 'AC not working',
      status: 'unsolved',
      createdAt: DateTime(2026, 3, 21),
      imageUrl: 'meeting_room',
    ),
    TicketModel(
      id: 't5',
      ticketNumber: '0022',
      fullName: 'John Smith',
      location: 'Meeting Room A',
      problemDetail: 'Projector displaying blurry image',
      status: 'on_process',
      createdAt: DateTime(2026, 1, 29),
      imageUrl: 'meeting_room',
      assignedTo: 'Jeremy Hudson',
    ),
    TicketModel(
      id: 't6',
      ticketNumber: '0020',
      fullName: 'Maria Garcia',
      location: 'Reception',
      problemDetail: 'Phone system not receiving calls',
      status: 'on_process',
      createdAt: DateTime(2026, 1, 15),
      imageUrl: 'meeting_room',
      assignedTo: 'Sarah Chen',
    ),
  ];

  // ── History Tickets ──
  static final List<TicketModel> historyTickets = [
    TicketModel(
      id: 't7',
      ticketNumber: '0021',
      fullName: 'Ayumi Cass',
      location: 'Office Room 3B',
      problemDetail: 'Network connection keeps dropping',
      status: 'finished',
      createdAt: DateTime(2025, 12, 5),
      imageUrl: 'meeting_room',
    ),
  ];

  // ── Chat Messages ──
  static final List<MessageModel> chatMessages = [
    MessageModel(
      id: 'm1',
      senderId: 'h1',
      senderName: 'Helpdesk',
      content: 'Hello there Ayumi! May I help you with something?',
      timestamp: DateTime(2026, 3, 21, 7, 20),
      isMe: false,
    ),
    MessageModel(
      id: 'm2',
      senderId: 'u1',
      senderName: 'Ayumi Cass',
      content: 'Yes please, i have a complain that the ac in library is not working',
      timestamp: DateTime(2026, 3, 21, 7, 20),
      isMe: true,
    ),
    MessageModel(
      id: 'm3',
      senderId: 'h1',
      senderName: 'Helpdesk',
      content: 'Thank you for telling us the problem, our staff is on their way to fix that',
      timestamp: DateTime(2026, 3, 21, 7, 20),
      isMe: false,
    ),
    MessageModel(
      id: 'm4',
      senderId: 'u1',
      senderName: 'Ayumi Cass',
      content: 'Thank you!',
      timestamp: DateTime(2026, 3, 21, 7, 20),
      isMe: true,
    ),
  ];

  // ── User Notifications ──
  static final List<NotificationModel> userNotifications = [
    NotificationModel(
      id: 'n1',
      title: 'Your Ticket Has Been Created',
      type: 'ticket_created',
      createdAt: DateTime(2026, 3, 21),
    ),
    NotificationModel(
      id: 'n2',
      title: 'Your Ticket Has Been Created',
      type: 'ticket_created',
      createdAt: DateTime(2026, 1, 26),
    ),
    NotificationModel(
      id: 'n3',
      title: 'Your Ticket Has Been Approved',
      type: 'ticket_approved',
      createdAt: DateTime(2025, 12, 16),
    ),
    NotificationModel(
      id: 'n4',
      title: 'New Update 1.1.3.1 Available',
      type: 'update_available',
      createdAt: DateTime(2025, 5, 19),
    ),
  ];

  // ── Helpdesk Notifications ──
  static final List<NotificationModel> helpdeskNotifications = [
    NotificationModel(
      id: 'n5',
      title: 'New Ticket Available',
      type: 'new_ticket',
      createdAt: DateTime(2026, 3, 31),
    ),
    NotificationModel(
      id: 'n6',
      title: 'New Ticket Available',
      type: 'new_ticket',
      createdAt: DateTime(2026, 1, 26),
    ),
    NotificationModel(
      id: 'n7',
      title: 'New Update 1.1.3.1 Available',
      type: 'update_available',
      createdAt: DateTime(2025, 5, 19),
    ),
  ];

  // ── Tracking Steps ──
  static final List<Map<String, dynamic>> trackingSteps = [
    {
      'title': 'Ticket Created',
      'description': 'Your ticket has been submitted successfully',
      'date': '21 March 2026, 10:00',
      'isCompleted': true,
    },
    {
      'title': 'Ticket Received',
      'description': 'Helpdesk has received your ticket',
      'date': '21 March 2026, 10:15',
      'isCompleted': true,
    },
    {
      'title': 'Assigned to Staff',
      'description': 'Assigned to Jeremy Hudson',
      'date': '21 March 2026, 10:30',
      'isCompleted': true,
    },
    {
      'title': 'On Process',
      'description': 'Staff is working on your issue',
      'date': '21 March 2026, 11:00',
      'isCompleted': true,
    },
    {
      'title': 'Resolved',
      'description': 'Issue has been resolved',
      'date': '',
      'isCompleted': false,
    },
  ];
}
