import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../theme/app_theme.dart';
import '../../widgets/hub_tag.dart';

class EditableProfileResult {
  const EditableProfileResult({
    required this.bio,
    required this.skills,
    this.avatarBytes,
    this.coverBytes,
  });

  final String bio;
  final List<String> skills;
  final Uint8List? avatarBytes;
  final Uint8List? coverBytes;
}

class EditProfileSheet extends StatefulWidget {
  const EditProfileSheet({
    super.key,
    required this.initialBio,
    required this.initialSkills,
    this.initialAvatarBytes,
    this.initialCoverBytes,
  });

  final String initialBio;
  final List<String> initialSkills;
  final Uint8List? initialAvatarBytes;
  final Uint8List? initialCoverBytes;

  @override
  State<EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<EditProfileSheet> {
  static const _skillPool = [
    '移动端',
    'Flutter',
    'UI',
    'FastAPI',
    'Node',
    'Figma',
    'Git',
    '数据分析',
    '文案',
    'PPT',
    '演讲',
    '产品原型',
  ];

  final _picker = ImagePicker();
  final _customSkillController = TextEditingController();
  late final TextEditingController _bioController;
  late final Set<String> _skills;
  Uint8List? _avatarBytes;
  Uint8List? _coverBytes;

  @override
  void initState() {
    super.initState();
    _bioController = TextEditingController(text: widget.initialBio);
    _skills = {...widget.initialSkills};
    _avatarBytes = widget.initialAvatarBytes;
    _coverBytes = widget.initialCoverBytes;
  }

  @override
  void dispose() {
    _bioController.dispose();
    _customSkillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 12,
          bottom: MediaQuery.viewInsetsOf(context).bottom + 16,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 36,
                  height: 4,
                  decoration: BoxDecoration(
                    color: AppTheme.border,
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  const Expanded(
                    child: Text(
                      '编辑资料',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  TextButton(onPressed: _save, child: const Text('保存')),
                ],
              ),
              const SizedBox(height: 12),
              _ImageEditor(
                title: '背景图',
                height: 118,
                imageBytes: _coverBytes,
                icon: Icons.wallpaper_outlined,
                onTap: () => _pickImage(isCover: true),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _AvatarEditor(
                    imageBytes: _avatarBytes,
                    onTap: () => _pickImage(isCover: false),
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Text(
                      '头像和背景图只保存在本地 mock 状态，后面可直接替换为上传接口。',
                      style: TextStyle(color: AppTheme.faintText, height: 1.4),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              const Text('简介', style: TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              TextField(
                controller: _bioController,
                maxLength: 80,
                minLines: 2,
                maxLines: 3,
                decoration: const InputDecoration(hintText: '用一句话说明你正在做什么'),
              ),
              const SizedBox(height: 12),
              const Text('技能标签', style: TextStyle(fontWeight: FontWeight.w900)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _skillPool
                    .map(
                      (skill) => HubTag(
                        skill,
                        selected: _skills.contains(skill),
                        onTap: () => _toggleSkill(skill),
                      ),
                    )
                    .toList(),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _customSkillController,
                      maxLength: 10,
                      decoration: const InputDecoration(
                        hintText: '自定义技能',
                        counterText: '',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: _addCustomSkill,
                      child: const Text('添加'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickImage({required bool isCover}) async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) {
      return;
    }
    final bytes = await image.readAsBytes();
    if (!mounted) {
      return;
    }
    setState(() {
      if (isCover) {
        _coverBytes = bytes;
      } else {
        _avatarBytes = bytes;
      }
    });
  }

  void _toggleSkill(String skill) {
    setState(() {
      if (_skills.contains(skill)) {
        _skills.remove(skill);
      } else {
        _skills.add(skill);
      }
    });
  }

  void _addCustomSkill() {
    final value = _customSkillController.text.trim();
    if (value.isEmpty || value.length > 10) {
      return;
    }
    setState(() {
      _skills.add(value);
      _customSkillController.clear();
    });
  }

  void _save() {
    Navigator.of(context).pop(
      EditableProfileResult(
        bio: _bioController.text.trim(),
        skills: _skills.toList(),
        avatarBytes: _avatarBytes,
        coverBytes: _coverBytes,
      ),
    );
  }
}

class _ImageEditor extends StatelessWidget {
  const _ImageEditor({
    required this.title,
    required this.height,
    required this.imageBytes,
    required this.icon,
    required this.onTap,
  });

  final String title;
  final double height;
  final Uint8List? imageBytes;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppTheme.chipBg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppTheme.border),
          image: imageBytes == null
              ? null
              : DecorationImage(
                  image: MemoryImage(imageBytes!),
                  fit: BoxFit.cover,
                ),
        ),
        child: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 17, color: AppTheme.primaryRed),
                const SizedBox(width: 6),
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AvatarEditor extends StatelessWidget {
  const _AvatarEditor({required this.imageBytes, required this.onTap});

  final Uint8List? imageBytes;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: CircleAvatar(
        radius: 36,
        backgroundColor: AppTheme.softRed,
        backgroundImage: imageBytes == null ? null : MemoryImage(imageBytes!),
        child: imageBytes == null
            ? const Icon(Icons.person_outline, color: AppTheme.primaryRed)
            : null,
      ),
    );
  }
}
