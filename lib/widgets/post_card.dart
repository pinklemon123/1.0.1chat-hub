import 'package:flutter/material.dart';

import '../models/hub_models.dart';
import '../theme/app_theme.dart';
import 'hub_tag.dart';

class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.post, this.onTap, this.onAuthorTap});

  final Post post;
  final VoidCallback? onTap;
  final VoidCallback? onAuthorTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Avatar(name: post.author),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: onAuthorTap,
                          borderRadius: BorderRadius.circular(4),
                          child: Text(
                            '${post.author} · ${post.createdAt}',
                            style: const TextStyle(
                              color: AppTheme.faintText,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          post.title,
                          style: const TextStyle(
                            fontSize: 18,
                            height: 1.25,
                            fontWeight: FontWeight.w900,
                            color: AppTheme.darkText,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                post.summary,
                style: const TextStyle(height: 1.45, color: AppTheme.mutedText),
              ),
              const SizedBox(height: 12),
              _PostImagePreview(label: post.imageLabel),
              if (post.missingSkills.isNotEmpty) ...[
                const SizedBox(height: 12),
                _MissingSkills(skills: post.missingSkills),
              ],
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: post.tags.take(3).map(HubTag.new).toList(),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  if (post.openSlots > 0) ...[
                    const Icon(
                      Icons.group_outlined,
                      size: 16,
                      color: AppTheme.mutedText,
                    ),
                    const SizedBox(width: 4),
                    Text('缺 ${post.openSlots} 人'),
                  ] else
                    Text(
                      post.board,
                      style: const TextStyle(
                        color: AppTheme.faintText,
                        fontSize: 12,
                      ),
                    ),
                  const SizedBox(width: 10),
                  Text(
                    post.status,
                    style: const TextStyle(
                      color: AppTheme.faintText,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  const Icon(
                    Icons.local_fire_department_outlined,
                    size: 16,
                    color: AppTheme.faintText,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    '${post.heat}',
                    style: const TextStyle(
                      color: AppTheme.faintText,
                      fontSize: 12,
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
}

class _PostImagePreview extends StatelessWidget {
  const _PostImagePreview({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.chipBg,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.image_outlined, color: AppTheme.faintText),
            const SizedBox(height: 6),
            Text(
              label,
              style: const TextStyle(
                color: AppTheme.mutedText,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 17,
      backgroundColor: AppTheme.softRed,
      child: Text(
        name.substring(0, 1),
        style: const TextStyle(
          color: AppTheme.primaryRed,
          fontSize: 13,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }
}

class _MissingSkills extends StatelessWidget {
  const _MissingSkills({required this.skills});

  final List<String> skills;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.softRed,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '当前缺：${skills.join(' / ')}',
        style: const TextStyle(
          color: AppTheme.primaryRed,
          fontSize: 13,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}
