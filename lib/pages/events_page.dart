import 'package:flutter/material.dart';

import '../models/event_model.dart';
import 'events/team_list_page.dart';
import '../services/event_service.dart';
import '../theme/app_theme.dart';
import '../widgets/brand_mark.dart';
import '../widgets/hub_tag.dart';
import '../widgets/section_header.dart';

class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const eventService = EventService();
    final events = eventService.listEvents();

    return Scaffold(
      appBar: AppBar(title: const Text('近期赛事')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
        children: [
          const _EventsHero(),
          const SizedBox(height: 22),
          SectionHeader(title: '正在招募', action: '${events.length} 个赛事'),
          const SizedBox(height: 10),
          ...events.expand(
            (event) => [_EventCard(event: event), const SizedBox(height: 12)],
          ),
        ],
      ),
    );
  }
}

class _EventsHero extends StatelessWidget {
  const _EventsHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 168,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
        image: const DecorationImage(
          image: AssetImage(BrandMark.assetPath),
          fit: BoxFit.cover,
          opacity: 0.12,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 0,
            bottom: 0,
            child: Icon(
              Icons.emoji_events_outlined,
              size: 92,
              color: AppTheme.primaryRed.withValues(alpha: 0.08),
            ),
          ),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              HubTag('近期赛事', selected: true),
              Spacer(),
              Text(
                '从赛事开始找队友',
                style: TextStyle(
                  color: AppTheme.darkText,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '把蓝桥杯、数模、挑战杯和 AI 应用赛聚合到一个入口。',
                style: TextStyle(color: AppTheme.mutedText, height: 1.4),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EventCard extends StatelessWidget {
  const _EventCard({required this.event});

  final CampusEvent event;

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
                  width: 42,
                  height: 42,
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
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        event.deadline,
                        style: const TextStyle(
                          color: AppTheme.faintText,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
                HubTag(event.status, selected: event.status == '高热度'),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              event.summary,
              style: const TextStyle(color: AppTheme.mutedText, height: 1.5),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: event.tags.map(HubTag.new).toList(),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                const Icon(
                  Icons.groups_2_outlined,
                  size: 18,
                  color: AppTheme.faintText,
                ),
                const SizedBox(width: 5),
                Text(
                  '${event.teamCount} 个队伍正在组队',
                  style: const TextStyle(
                    color: AppTheme.faintText,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                TextButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => TeamListPage(event: event),
                      ),
                    );
                  },
                  icon: const Icon(Icons.arrow_forward),
                  label: const Text('查看组队'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
