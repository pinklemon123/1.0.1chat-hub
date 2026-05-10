import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../models/hub_models.dart';
import '../theme/app_theme.dart';
import 'brand_mark.dart';
import 'hub_tag.dart';
import 'post_card.dart';
import 'project_card.dart';
import 'section_header.dart';

class ProfileShowcase extends StatelessWidget {
  const ProfileShowcase({
    super.key,
    required this.user,
    required this.posts,
    required this.isCurrentUser,
    required this.onPostTap,
    required this.onPrimaryAction,
    this.avatarBytes,
    this.coverBytes,
    this.bio,
    this.skills,
  });

  final HubUser user;
  final List<Post> posts;
  final bool isCurrentUser;
  final ValueChanged<Post> onPostTap;
  final VoidCallback onPrimaryAction;
  final Uint8List? avatarBytes;
  final Uint8List? coverBytes;
  final String? bio;
  final List<String>? skills;

  @override
  Widget build(BuildContext context) {
    final pinned = user.projects.isEmpty ? null : user.projects.first;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
      children: [
        _ProfileHero(
          user: user,
          isCurrentUser: isCurrentUser,
          avatarBytes: avatarBytes,
          coverBytes: coverBytes,
          bio: bio ?? user.bio,
        ),
        const SizedBox(height: 18),
        const SectionHeader(title: '正在进行'),
        const SizedBox(height: 10),
        _NowPanel(user: user, pinned: pinned),
        const SizedBox(height: 18),
        const SectionHeader(title: '技能'),
        const SizedBox(height: 10),
        _SkillScroller(skills: (skills ?? user.skills).take(10).toList()),
        if (pinned != null) ...[
          const SizedBox(height: 22),
          const SectionHeader(title: 'Pinned Project'),
          const SizedBox(height: 10),
          ProjectCard(project: pinned),
        ],
        if (user.projects.length > 1) ...[
          const SizedBox(height: 22),
          const SectionHeader(title: '项目展示'),
          const SizedBox(height: 10),
          ...user.projects
              .skip(1)
              .expand(
                (project) => [
                  ProjectCard(project: project),
                  const SizedBox(height: 12),
                ],
              ),
        ],
        const SizedBox(height: 10),
        const SectionHeader(title: '最近动态'),
        const SizedBox(height: 10),
        _ActivityList(posts: posts),
        const SizedBox(height: 22),
        SectionHeader(title: '发过的内容', action: '${posts.length} 条'),
        const SizedBox(height: 10),
        if (posts.isEmpty)
          const _EmptyPosts()
        else
          ...posts.expand(
            (post) => [
              PostCard(post: post, onTap: () => onPostTap(post)),
              const SizedBox(height: 12),
            ],
          ),
        const SizedBox(height: 8),
        FilledButton.icon(
          onPressed: onPrimaryAction,
          icon: Icon(isCurrentUser ? Icons.edit_outlined : Icons.lock_open),
          label: Text(isCurrentUser ? '编辑个人主页' : '申请联系'),
        ),
      ],
    );
  }
}

class _ProfileHero extends StatelessWidget {
  const _ProfileHero({
    required this.user,
    required this.isCurrentUser,
    required this.bio,
    this.avatarBytes,
    this.coverBytes,
  });

  final HubUser user;
  final bool isCurrentUser;
  final String bio;
  final Uint8List? avatarBytes;
  final Uint8List? coverBytes;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 132,
            decoration: BoxDecoration(
              color: Colors.white,
              image: DecorationImage(
                image: coverBytes == null
                    ? const AssetImage(BrandMark.assetPath)
                    : MemoryImage(coverBytes!) as ImageProvider,
                fit: BoxFit.cover,
                opacity: coverBytes == null ? 0.18 : 1,
              ),
            ),
            child: Container(
              alignment: Alignment.bottomLeft,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Colors.white],
                ),
              ),
              child: const Text(
                'Campus Open Collaboration',
                style: TextStyle(
                  color: AppTheme.primaryRed,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Transform.translate(
              offset: const Offset(0, -26),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 36,
                          backgroundColor: AppTheme.softRed,
                          backgroundImage: avatarBytes == null
                              ? null
                              : MemoryImage(avatarBytes!),
                          child: avatarBytes == null
                              ? Text(
                                  user.name.substring(0, 1),
                                  style: const TextStyle(
                                    color: AppTheme.primaryRed,
                                    fontSize: 28,
                                    fontWeight: FontWeight.w900,
                                  ),
                                )
                              : null,
                        ),
                      ),
                      const Spacer(),
                      HubTag(user.status, selected: true),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    user.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w900,
                      height: 1.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    user.direction,
                    style: const TextStyle(
                      color: AppTheme.faintText,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    bio,
                    style: const TextStyle(
                      color: AppTheme.mutedText,
                      height: 1.55,
                    ),
                  ),
                  if (!isCurrentUser) ...[
                    const SizedBox(height: 10),
                    const Text(
                      '联系方式将在对方同意后开放。',
                      style: TextStyle(color: AppTheme.faintText, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SkillScroller extends StatelessWidget {
  const _SkillScroller({required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: skills
            .map(
              (skill) => Padding(
                padding: const EdgeInsets.only(right: 8),
                child: HubTag(skill),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _NowPanel extends StatelessWidget {
  const _NowPanel({required this.user, required this.pinned});

  final HubUser user;
  final PortfolioProject? pinned;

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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pinned == null ? user.status : '正在开发：${pinned!.title}',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w900,
              color: AppTheme.darkText,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            pinned == null ? user.bio : pinned!.summary,
            style: const TextStyle(color: AppTheme.mutedText, height: 1.45),
          ),
          if (pinned != null && pinned!.needs.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              '当前缺：${pinned!.needs.join(' / ')}',
              style: const TextStyle(
                color: AppTheme.primaryRed,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ActivityList extends StatelessWidget {
  const _ActivityList({required this.posts});

  final List<Post> posts;

  @override
  Widget build(BuildContext context) {
    final items = posts.isEmpty
        ? ['更新了个人主页', '整理了项目展示']
        : posts
              .take(3)
              .map((post) => '${post.createdAt}：发布了「${post.title}」')
              .toList();

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            ListTile(
              dense: true,
              leading: const Icon(
                Icons.bolt_outlined,
                color: AppTheme.primaryRed,
                size: 20,
              ),
              title: Text(
                items[i],
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            if (i != items.length - 1) const Divider(indent: 52),
          ],
        ],
      ),
    );
  }
}

class _EmptyPosts extends StatelessWidget {
  const _EmptyPosts();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Text('还没有公开内容。', style: TextStyle(color: AppTheme.mutedText)),
      ),
    );
  }
}
