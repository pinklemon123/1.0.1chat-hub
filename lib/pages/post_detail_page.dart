import 'package:flutter/material.dart';

import '../models/hub_models.dart';
import '../services/match_service.dart';
import '../services/user_service.dart';
import '../theme/app_theme.dart';
import '../widgets/candidate_tile.dart';
import '../widgets/comment_input_bar.dart';
import '../widgets/hub_tag.dart';
import '../widgets/section_header.dart';
import 'chat/chat_page.dart';
import 'user_profile_page.dart';

class PostDetailPage extends StatefulWidget {
  const PostDetailPage({super.key, required this.post});

  final Post post;

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  late final List<PostComment> _comments = [...widget.post.comments];

  @override
  Widget build(BuildContext context) {
    const matchService = MatchService();
    const userService = UserService();
    final author = userService.userById(widget.post.authorId);
    final candidates = matchService.listCandidates().take(3).toList();

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(title: const Text('帖子详情')),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
              children: [
                _PostIntro(
                  post: widget.post,
                  author: author,
                  onAuthorTap: _openUser,
                ),
                const SizedBox(height: 18),
                const SectionHeader(title: '项目展示'),
                const SizedBox(height: 10),
                _PostImage(label: widget.post.imageLabel),
                if (widget.post.missingSkills.isNotEmpty) ...[
                  const SizedBox(height: 18),
                  const SectionHeader(title: '缺少技能'),
                  const SizedBox(height: 10),
                  _SkillPanel(skills: widget.post.missingSkills),
                ],
                const SizedBox(height: 18),
                const SectionHeader(title: '标签'),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: widget.post.tags.map(HubTag.new).toList(),
                ),
                if (widget.post.type == '组队帖') ...[
                  const SizedBox(height: 22),
                  const SectionHeader(title: '推荐队友'),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 170,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: candidates.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final candidate = candidates[index];
                        return SizedBox(
                          width: 286,
                          child: GestureDetector(
                            onTap: () => _openUser(
                              userService.userById(candidate.userId),
                            ),
                            child: CandidateTile(candidate: candidate),
                          ),
                        );
                      },
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => _openUser(author),
                        icon: const Icon(Icons.person_outline),
                        label: const Text('看主页'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ChatPage(user: author),
                            ),
                          );
                        },
                        icon: const Icon(Icons.chat_bubble_outline),
                        label: const Text('申请联系'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                SectionHeader(title: '评论', action: '${_comments.length} 条'),
                const SizedBox(height: 10),
                ..._comments.map((comment) => _CommentTile(comment: comment)),
              ],
            ),
          ),
          CommentInputBar(onSend: _addComment),
        ],
      ),
    );
  }

  void _openUser(HubUser user) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => UserProfilePage(user: user)),
    );
  }

  void _addComment(String value) {
    final text = value.trim();
    if (text.isEmpty) {
      return;
    }
    setState(() {
      _comments.add(PostComment(author: '镜湖夜航', content: text, time: '刚刚'));
    });
  }
}

class _PostIntro extends StatelessWidget {
  const _PostIntro({
    required this.post,
    required this.author,
    required this.onAuthorTap,
  });

  final Post post;
  final HubUser author;
  final ValueChanged<HubUser> onAuthorTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () => onAuthorTap(author),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: AppTheme.softRed,
                    child: Text(
                      author.name.substring(0, 1),
                      style: const TextStyle(
                        color: AppTheme.primaryRed,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          author.name,
                          style: const TextStyle(fontWeight: FontWeight.w900),
                        ),
                        Text(
                          '${author.direction} · ${post.createdAt}',
                          style: const TextStyle(
                            color: AppTheme.faintText,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  HubTag(post.type, selected: true),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Text(
              post.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
                height: 1.22,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              post.summary,
              style: const TextStyle(
                height: 1.6,
                color: AppTheme.mutedText,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PostImage extends StatelessWidget {
  const _PostImage({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 188,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.chipBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.image_outlined, size: 42, color: AppTheme.faintText),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              color: AppTheme.mutedText,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillPanel extends StatelessWidget {
  const _SkillPanel({required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: skills.map((skill) => HubTag(skill, selected: true)).toList(),
      ),
    );
  }
}

class _CommentTile extends StatelessWidget {
  const _CommentTile({required this.comment});

  final PostComment comment;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 16,
            backgroundColor: AppTheme.chipBg,
            foregroundColor: AppTheme.mutedText,
            child: Text(comment.author.substring(0, 1)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppTheme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          comment.author,
                          style: const TextStyle(fontWeight: FontWeight.w800),
                        ),
                      ),
                      Text(
                        comment.time,
                        style: const TextStyle(
                          color: AppTheme.faintText,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    comment.content,
                    style: const TextStyle(
                      color: AppTheme.mutedText,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
