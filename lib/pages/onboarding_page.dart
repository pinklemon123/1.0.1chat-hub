import 'package:flutter/material.dart';

import '../services/taxonomy_service.dart';
import '../theme/app_theme.dart';
import '../widgets/hub_tag.dart';
import 'shell_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final _taxonomyService = const TaxonomyService();
  final _nameController = TextEditingController(text: '镜湖夜航');
  final _introController = TextEditingController(text: '软件学院 林镜，2024级，本科在读');
  final _customSkillController = TextEditingController();
  final _selectedSkills = <String>{'界面设计', '移动端', '需求整理'};
  String _category = '理学类';
  String _board = '软件';

  @override
  void dispose() {
    _nameController.dispose();
    _introController.dispose();
    _customSkillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final boards = _taxonomyService.boards[_category] ?? const <String>[];

    return Scaffold(
      appBar: AppBar(title: const Text('完善个人标签')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        children: [
          const Text(
            '统一认证已通过',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          const Text(
            '这里选的是兴趣和能力标签，用来推荐队友和内容。真实身份后端会通过学校系统校验，App 内展示你自己写的昵称。',
            style: TextStyle(height: 1.5, color: AppTheme.mutedText),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'App 内昵称'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _introController,
            maxLength: 40,
            decoration: const InputDecoration(labelText: '介绍：学院和姓名'),
          ),
          const SizedBox(height: 12),
          const Text('方向', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _taxonomyService.categoryTabs
                .where((value) => value != '全部')
                .map(
                  (value) => HubTag(
                    value,
                    selected: value == _category,
                    onTap: () {
                      setState(() {
                        _category = value;
                        _board = _taxonomyService.boards[value]!.first;
                      });
                    },
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: boards
                .map(
                  (value) => HubTag(
                    value,
                    selected: value == _board,
                    onTap: () => setState(() => _board = value),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          const Text('感兴趣的标签', style: TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _taxonomyService.skillPool
                .map(
                  (skill) => HubTag(
                    skill,
                    selected: _selectedSkills.contains(skill),
                    onTap: () => _toggleSkill(skill),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _customSkillController,
                  maxLength: 15,
                  decoration: const InputDecoration(
                    labelText: '自定义技能介绍',
                    counterText: '',
                  ),
                ),
              ),
              const SizedBox(width: 10),
              FilledButton(onPressed: _addCustomSkill, child: const Text('添加')),
            ],
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute<void>(builder: (_) => const ShellPage()),
              );
            },
            icon: const Icon(Icons.check),
            label: const Text('进入镜湖-hub'),
          ),
        ],
      ),
    );
  }

  void _toggleSkill(String skill) {
    setState(() {
      if (_selectedSkills.contains(skill)) {
        _selectedSkills.remove(skill);
      } else {
        _selectedSkills.add(skill);
      }
    });
  }

  void _addCustomSkill() {
    final value = _customSkillController.text.trim();
    if (value.isEmpty || value.length > 15) {
      return;
    }
    setState(() {
      _selectedSkills.add(value);
      _customSkillController.clear();
    });
  }
}
