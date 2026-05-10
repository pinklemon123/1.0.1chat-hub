import 'package:flutter/material.dart';

import '../../models/hub_models.dart';
import '../../services/chat_service.dart';
import '../../theme/app_theme.dart';
import 'widgets/chat_input_bar.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key, required this.user});

  final HubUser user;

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final _messages = [...const ChatService().listMessages()];
  final _quickReplies = const [
    '你好，我看到你在找移动端同学。',
    '我们队还缺数据分析吗？',
    '可以看看项目需求吗？',
    '方便交换联系方式吗？',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.user.name),
            Text(
              widget.user.direction,
              style: const TextStyle(
                color: AppTheme.faintText,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                return _MessageBubble(message: _messages[index]);
              },
            ),
          ),
          ChatInputBar(quickReplies: _quickReplies, onSend: _send),
        ],
      ),
    );
  }

  void _send(String text) {
    final value = text.trim();
    if (value.isEmpty) {
      return;
    }
    setState(() {
      _messages.add(
        ChatMessage(sender: '我', content: value, time: '刚刚', mine: true),
      );
    });
  }
}

class _MessageBubble extends StatelessWidget {
  const _MessageBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: message.mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        constraints: const BoxConstraints(maxWidth: 310),
        decoration: BoxDecoration(
          color: message.mine ? AppTheme.primaryRed : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: message.mine ? AppTheme.primaryRed : AppTheme.border,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              message.content,
              style: TextStyle(
                height: 1.45,
                color: message.mine ? Colors.white : AppTheme.darkText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              message.time,
              style: TextStyle(
                color: message.mine
                    ? Colors.white.withValues(alpha: 0.7)
                    : AppTheme.faintText,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
