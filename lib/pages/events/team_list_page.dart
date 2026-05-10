import 'package:flutter/material.dart';

import '../../models/event_model.dart';
import '../../models/team_group_model.dart';
import '../../services/team_service.dart';
import '../../theme/app_theme.dart';
import '../../widgets/hub_tag.dart';
import '../../widgets/section_header.dart';

class TeamListPage extends StatelessWidget {
  const TeamListPage({super.key, required this.event});

  final CampusEvent event;

  @override
  Widget build(BuildContext context) {
    final groups = const TeamService().groupsForEvent(event.title);

    return Scaffold(
      appBar: AppBar(title: Text(event.title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
        children: [
          _EventSummary(event: event),
          const SizedBox(height: 22),
          SectionHeader(title: '已有队伍', action: '${groups.length} 个'),
          const SizedBox(height: 10),
          if (groups.isEmpty)
            const _EmptyTeams()
          else
            ...groups.expand(
              (group) => [_TeamCard(group: group), const SizedBox(height: 12)],
            ),
        ],
      ),
    );
  }
}

class _EventSummary extends StatelessWidget {
  const _EventSummary({required this.event});

  final CampusEvent event;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppTheme.softRed,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(event.icon, color: AppTheme.primaryRed),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.title,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  event.deadline,
                  style: const TextStyle(
                    color: AppTheme.faintText,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  event.summary,
                  style: const TextStyle(
                    color: AppTheme.mutedText,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TeamCard extends StatelessWidget {
  const _TeamCard({required this.group});

  final TeamGroup group;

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
                Expanded(
                  child: Text(
                    group.name,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                HubTag(group.isFull ? '已满' : '招募中', selected: !group.isFull),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              group.summary,
              style: const TextStyle(color: AppTheme.mutedText, height: 1.45),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: group.isFull
                  ? [HubTag('${group.currentCount}/${group.maxCount} 人')]
                  : [
                      HubTag('${group.currentCount}/${group.maxCount} 人'),
                      ...group.missingRoles.map((role) => HubTag('缺 $role')),
                    ],
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(
                  Icons.person_outline,
                  size: 17,
                  color: AppTheme.faintText,
                ),
                const SizedBox(width: 5),
                Text(
                  '队长：${group.leader}',
                  style: const TextStyle(
                    color: AppTheme.faintText,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: group.isFull
                      ? null
                      : () => _confirmJoin(context, group),
                  icon: const Icon(Icons.handshake_outlined),
                  label: const Text('申请加入'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmJoin(BuildContext context, TeamGroup group) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('联系队长？'),
          content: Text('申请加入「${group.name}」，将向 ${group.leader} 发送联系请求。'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('发送申请'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !context.mounted) {
      return;
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('已向 ${group.leader} 发送申请')));
  }
}

class _EmptyTeams extends StatelessWidget {
  const _EmptyTeams();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('暂时没有队伍，可以先发布一个招募。'),
      ),
    );
  }
}
