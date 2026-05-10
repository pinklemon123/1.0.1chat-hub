import 'package:flutter/material.dart';

import '../models/hub_models.dart';
import '../services/post_service.dart';
import '../services/user_service.dart';
import '../widgets/profile_showcase.dart';
import 'chat/chat_page.dart';
import 'post_detail_page.dart';

class UserProfilePage extends StatelessWidget {
  const UserProfilePage({super.key, required this.user});

  final HubUser user;

  @override
  Widget build(BuildContext context) {
    const postService = PostService();
    const userService = UserService();
    final posts = postService.postsByAuthor(user.id);

    return Scaffold(
      appBar: AppBar(title: Text(user.name)),
      body: ProfileShowcase(
        user: user,
        posts: posts,
        isCurrentUser: user.id == userService.currentUser.id,
        onPostTap: (post) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => PostDetailPage(post: post)),
          );
        },
        onPrimaryAction: user.id == userService.currentUser.id
            ? () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('个人主页编辑入口已预留')));
              }
            : () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(builder: (_) => ChatPage(user: user)),
                );
              },
      ),
    );
  }
}
