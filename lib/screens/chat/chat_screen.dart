import 'package:flutter/material.dart';
import '../../config/app_colors.dart';
import '../../data/dummy_data.dart';
import '../../widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});
  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _msgCtrl = TextEditingController();
  late List<Map<String, dynamic>> _messages;

  @override
  void initState() {
    super.initState();
    _messages = DummyData.chatMessages.map((m) => {'message': m.content, 'time': '${m.timestamp.hour}:${m.timestamp.minute.toString().padLeft(2, '0')}', 'isMe': m.isMe}).toList();
  }

  @override
  void dispose() { _msgCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.primary,
      appBar: AppBar(
        backgroundColor: Colors.transparent, elevation: 0,
        leading: IconButton(icon: const Icon(Icons.arrow_back, color: Colors.white), onPressed: () => Navigator.pop(context)),
        title: Row(children: [
          CircleAvatar(radius: 18, backgroundColor: Colors.white.withValues(alpha: 0.2), child: const Icon(Icons.support_agent, color: Colors.white, size: 20)),
          const SizedBox(width: 10),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text('Helpdesk', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 16)),
            Row(children: [Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle)), const SizedBox(width: 4), Text('Online', style: TextStyle(color: AppColors.success, fontSize: 11))]),
          ]),
        ]),
      ),
      body: Container(
        decoration: BoxDecoration(color: isDark ? AppColors.backgroundDark : AppColors.backgroundLight, borderRadius: const BorderRadius.only(topLeft: Radius.circular(28), topRight: Radius.circular(28))),
        child: Column(children: [
          Expanded(child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 20, 16, 10),
            itemCount: _messages.length,
            itemBuilder: (ctx, i) => ChatBubble(message: _messages[i]['message'], time: _messages[i]['time'], isMe: _messages[i]['isMe'], showReactions: !(_messages[i]['isMe'] as bool)),
          )),
          // Message input
          Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 10, 10),
            decoration: BoxDecoration(color: isDark ? AppColors.surfaceDark : Colors.white, boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, -2))]),
            child: SafeArea(child: Row(children: [
              Expanded(child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: BoxDecoration(color: isDark ? AppColors.cardDark : AppColors.surfaceLight, borderRadius: BorderRadius.circular(24)),
                child: TextField(controller: _msgCtrl, decoration: const InputDecoration(hintText: 'Type your message here...', border: InputBorder.none, enabledBorder: InputBorder.none, focusedBorder: InputBorder.none, contentPadding: EdgeInsets.symmetric(vertical: 12)), style: const TextStyle(fontSize: 14)),
              )),
              const SizedBox(width: 8),
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(gradient: AppColors.primaryGradient, shape: BoxShape.circle),
                child: IconButton(icon: const Icon(Icons.send, color: Colors.white, size: 20), onPressed: () {
                  if (_msgCtrl.text.trim().isEmpty) return;
                  setState(() { _messages.add({'message': _msgCtrl.text.trim(), 'time': '${TimeOfDay.now().hour}:${TimeOfDay.now().minute.toString().padLeft(2, '0')}', 'isMe': true}); _msgCtrl.clear(); });
                }),
              ),
            ])),
          ),
        ]),
      ),
    );
  }
}
