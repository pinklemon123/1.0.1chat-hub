import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/section_header.dart';

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('管理后台')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: const [
          SectionHeader(title: '审核面板'),
          SizedBox(height: 12),
          _AdminStatGrid(),
          SizedBox(height: 18),
          SectionHeader(title: '待审核内容'),
          SizedBox(height: 10),
          _ReviewRow(title: 'AI 数学建模比赛招募', meta: '组队帖 · 待审核 · 陈舟'),
          SizedBox(height: 10),
          _ReviewRow(title: '校园活动报名系统后端招募', meta: '项目帖 · 有举报 · lain'),
          SizedBox(height: 18),
          SectionHeader(title: '后续后台功能'),
          SizedBox(height: 10),
          _FutureAdminList(),
        ],
      ),
    );
  }
}

class _AdminStatGrid extends StatelessWidget {
  const _AdminStatGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.9,
      children: const [
        _StatCard(label: '待审帖子', value: '12'),
        _StatCard(label: '举报', value: '3'),
        _StatCard(label: '封禁用户', value: '1'),
        _StatCard(label: '公告', value: '4'),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(color: AppTheme.mutedText)),
            const Spacer(),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                color: AppTheme.primaryRed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReviewRow extends StatelessWidget {
  const _ReviewRow({required this.title, required this.meta});

  final String title;
  final String meta;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
        subtitle: Text(meta),
        trailing: Wrap(
          spacing: 8,
          children: [
            IconButton(
              tooltip: '拒绝',
              onPressed: () {},
              icon: const Icon(Icons.close),
            ),
            IconButton(
              tooltip: '通过',
              onPressed: () {},
              icon: const Icon(Icons.check, color: AppTheme.primaryRed),
            ),
          ],
        ),
      ),
    );
  }
}

class _FutureAdminList extends StatelessWidget {
  const _FutureAdminList();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text(
          '删帖、封号、审核举报、推送公告、用户标签治理、联系申请风控。',
          style: TextStyle(height: 1.5, color: AppTheme.mutedText),
        ),
      ),
    );
  }
}
