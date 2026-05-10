import 'package:flutter/material.dart';

import '../../../models/hub_models.dart';
import '../../../widgets/post_card.dart';
import '../../../widgets/section_header.dart';

class PostFeed extends StatelessWidget {
  const PostFeed({
    super.key,
    required this.posts,
    required this.onPostTap,
    required this.onAuthorTap,
  });

  final List<Post> posts;
  final ValueChanged<Post> onPostTap;
  final ValueChanged<Post> onAuthorTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: '帖子流', action: '${posts.length} 条'),
        const SizedBox(height: 10),
        if (posts.isEmpty)
          const _EmptyState()
        else
          ...posts.expand(
            (post) => [
              PostCard(
                post: post,
                onTap: () => onPostTap(post),
                onAuthorTap: () => onAuthorTap(post),
              ),
              const SizedBox(height: 12),
            ],
          ),
      ],
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return const Card(
      child: Padding(
        padding: EdgeInsets.all(18),
        child: Text('当前筛选下暂无帖子，可以换个分类或发布一个招募。'),
      ),
    );
  }
}
