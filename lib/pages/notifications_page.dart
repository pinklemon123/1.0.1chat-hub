import 'package:flutter/material.dart';

import '../models/hub_models.dart';
import '../services/notification_service.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import '../widgets/section_header.dart';
import 'chat/chat_page.dart';
import 'recommendations_page.dart';
import 'user_profile_page.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const notificationService = NotificationService();
    const userService = UserService();

    return Scaffold(
      appBar: AppBar(title: const Text('通知')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          const SectionHeader(title: '待处理'),
          const SizedBox(height: 12),
          _ContactRequestCard(
            onMessage: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ChatPage(user: userService.userById('u_002')),
                ),
              );
            },
            onProfile: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      UserProfilePage(user: userService.userById('u_002')),
                ),
              );
            },
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: '通知流'),
          const SizedBox(height: 10),
          ...notificationService.listNotifications().expand(
            (item) => [
              _NotificationTile(item: item),
              const SizedBox(height: 10),
            ],
          ),
        ],
      ),
    );
  }
}

class _ContactRequestCard extends StatelessWidget {
  const _ContactRequestCard({required this.onMessage, required this.onProfile});

  final VoidCallback onMessage;
  final VoidCallback onProfile;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryRed,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    '陈舟申请联系你',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w900),
                  ),
                ),
                const Text(
                  '刚刚',
                  style: TextStyle(color: AppTheme.faintText, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              '对方想邀请你加入 AI 数学建模比赛队伍。同意后才会开放微信、QQ、邮箱。',
              style: TextStyle(height: 1.5, color: AppTheme.mutedText),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: onProfile,
                    icon: const Icon(Icons.person_outline),
                    label: const Text('看主页'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: onMessage,
                    icon: const Icon(Icons.chat_bubble_outline),
                    label: const Text('私信'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.item});

  final HubNotification item;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: () {
        if (item.type == '匹配推荐') {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) => const RecommendationsPage(),
            ),
          );
        }
      },
      child: ListTile(
        tileColor: item.unread ? Colors.white : AppTheme.pageBg,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: const BorderSide(color: AppTheme.border),
        ),
        leading: Stack(
          clipBehavior: Clip.none,
          children: [
            CircleAvatar(
              backgroundColor: item.unread ? AppTheme.softRed : AppTheme.chipBg,
              foregroundColor: item.unread
                  ? AppTheme.primaryRed
                  : AppTheme.mutedText,
              child: Icon(_iconForType(item.type), size: 20),
            ),
            if (item.unread)
              Positioned(
                right: -1,
                top: -1,
                child: Container(
                  width: 9,
                  height: 9,
                  decoration: const BoxDecoration(
                    color: AppTheme.primaryRed,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
          ],
        ),
        title: Text(
          item.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(item.body),
        ),
        trailing: Text(
          item.time,
          style: const TextStyle(color: AppTheme.mutedText, fontSize: 12),
        ),
      ),
    );
  }

  IconData _iconForType(String type) {
    switch (type) {
      case '联系申请':
        return Icons.handshake_outlined;
      case '匹配推荐':
        return Icons.auto_awesome_outlined;
      default:
        return Icons.campaign_outlined;
    }
  }
}
