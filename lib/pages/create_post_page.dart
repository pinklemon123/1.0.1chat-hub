import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../services/taxonomy_service.dart';
import '../theme/app_theme.dart';
import '../widgets/hub_tag.dart';
import '../widgets/section_header.dart';

class CreatePostPage extends StatefulWidget {
  const CreatePostPage({super.key});

  @override
  State<CreatePostPage> createState() => _CreatePostPageState();
}

class _CreatePostPageState extends State<CreatePostPage> {
  final _titleController = TextEditingController(text: 'AI 数学建模比赛招募');
  final _contentController = TextEditingController(
    text: '已有建模基础，希望找移动端和界面设计同学一起做展示。',
  );
  final _customTagController = TextEditingController();
  final _picker = ImagePicker();
  final _taxonomyService = const TaxonomyService();
  final _selectedSkills = <String>{'移动端', '界面设计'};
  final _customTags = <String>[];
  Uint8List? _selectedImageBytes;
  String? _selectedImageName;
  String _category = '理学类';
  String _board = '软件';
  String _postType = '组队帖';

  static const _tagsByCategory = {
    '理学类': ['数学建模', 'AI', 'Flutter', '数据分析', '移动端', '后端接口', '数据库', '可视化'],
    '文学类': ['文案', '策划', '演讲', 'PPT', '材料整理', '活动策划', '路演', '调研'],
  };

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _customTagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('发布')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
        children: [
          const SectionHeader(title: '发布协作'),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(
                value: '组队帖',
                label: Text('组队帖'),
                icon: Icon(Icons.groups_outlined),
              ),
              ButtonSegment(
                value: '技术帖',
                label: Text('技术帖'),
                icon: Icon(Icons.article_outlined),
              ),
            ],
            selected: {_postType},
            onSelectionChanged: (value) {
              setState(() => _postType = value.first);
            },
          ),
          const SizedBox(height: 8),
          Text(
            _postType == '组队帖' ? '写清楚正在做什么，以及最缺哪类队友。' : '技术帖会优先沉淀到个人主页。',
            style: const TextStyle(color: AppTheme.mutedText),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: '内容'),
          const SizedBox(height: 10),
          TextField(
            controller: _titleController,
            decoration: const InputDecoration(
              labelText: '标题',
              hintText: '例如：AI 数学建模比赛招募',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _contentController,
            minLines: 4,
            maxLines: 6,
            decoration: const InputDecoration(
              labelText: '内容',
              hintText: '写清楚项目、缺少技能、人数和当前进度',
            ),
          ),
          const SizedBox(height: 18),
          const SectionHeader(title: '分类'),
          const SizedBox(height: 10),
          _ChipScroller(
            children: ['理学类', '文学类']
                .map(
                  (value) => HubTag(
                    value,
                    selected: _category == value,
                    onTap: () {
                      setState(() {
                        _category = value;
                        _board = _taxonomyService.boards[value]!.first;
                        _selectedSkills
                          ..clear()
                          ..addAll(_tagsByCategory[value]!.take(2));
                      });
                    },
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 10),
          _ChipScroller(
            children: _taxonomyService.boards[_category]!
                .map(
                  (value) => HubTag(
                    value,
                    selected: _board == value,
                    onTap: () => setState(() => _board = value),
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 18),
          SectionHeader(title: _postType == '组队帖' ? '缺少技能' : '内容标签'),
          const SizedBox(height: 10),
          _ChipScroller(
            children: [
              ..._visibleTags.map(
                (skill) => HubTag(
                  skill,
                  selected: _selectedSkills.contains(skill),
                  onTap: () {
                    setState(() {
                      if (_selectedSkills.contains(skill)) {
                        _selectedSkills.remove(skill);
                      } else {
                        _selectedSkills.add(skill);
                      }
                    });
                  },
                ),
              ),
              HubTag(
                '+ 自定义',
                onTap: _customTags.length >= 3 ? null : _showCustomTagDialog,
              ),
            ].toList(),
          ),
          const SizedBox(height: 18),
          _ImagePickerCard(
            title: _postType == '组队帖' ? '添加招募海报或项目截图' : '添加技术展示图片',
            imageBytes: _selectedImageBytes,
            imageName: _selectedImageName,
            onTap: _pickImage,
          ),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    '发布预览',
                    style: TextStyle(fontWeight: FontWeight.w900),
                  ),
                  const SizedBox(height: 8),
                  Text(_titleController.text),
                  const SizedBox(height: 8),
                  Text(
                    '$_category / $_board · $_postType · ${_selectedSkills.length} 个标签',
                    style: const TextStyle(color: AppTheme.mutedText),
                  ),
                  if (_selectedImageName != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      '已添加图片：$_selectedImageName',
                      style: const TextStyle(color: AppTheme.mutedText),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('已保存为前端模拟发布，后续接入 POST /posts')),
              );
            },
            icon: const Icon(Icons.send_outlined),
            label: const Text('发布'),
          ),
        ],
      ),
    );
  }

  List<String> get _visibleTags {
    return [..._tagsByCategory[_category]!, ..._customTags];
  }

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);
    if (image == null) {
      return;
    }
    final bytes = await image.readAsBytes();
    if (!mounted) {
      return;
    }
    setState(() {
      _selectedImageBytes = bytes;
      _selectedImageName = image.name;
    });
  }

  Future<void> _showCustomTagDialog() async {
    _customTagController.clear();
    final tag = await showDialog<String>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('自定义标签'),
          content: TextField(
            controller: _customTagController,
            autofocus: true,
            maxLength: 10,
            decoration: const InputDecoration(hintText: '最多 10 个字'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('取消'),
            ),
            FilledButton(
              onPressed: () {
                Navigator.of(context).pop(_customTagController.text.trim());
              },
              child: const Text('添加'),
            ),
          ],
        );
      },
    );

    if (tag == null || tag.isEmpty) {
      return;
    }
    final normalized = tag.length > 10 ? tag.substring(0, 10) : tag;
    if (_customTags.contains(normalized) ||
        _selectedSkills.contains(normalized)) {
      return;
    }
    setState(() {
      _customTags.add(normalized);
      _selectedSkills.add(normalized);
    });
  }
}

class _ImagePickerCard extends StatelessWidget {
  const _ImagePickerCard({
    required this.title,
    required this.imageBytes,
    required this.imageName,
    required this.onTap,
  });

  final String title;
  final Uint8List? imageBytes;
  final String? imageName;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (imageBytes == null)
              SizedBox(
                height: 112,
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.add_photo_alternate_outlined,
                        color: AppTheme.primaryRed,
                        size: 32,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        title,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ],
                  ),
                ),
              )
            else
              AspectRatio(
                aspectRatio: 16 / 9,
                child: Image.memory(imageBytes!, fit: BoxFit.cover),
              ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      imageName ?? '从相册选择图片',
                      style: const TextStyle(
                        color: AppTheme.mutedText,
                        fontWeight: FontWeight.w700,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const Icon(Icons.chevron_right, color: AppTheme.faintText),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChipScroller extends StatelessWidget {
  const _ChipScroller({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: children
            .map(
              (child) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: child,
              ),
            )
            .toList(),
      ),
    );
  }
}
