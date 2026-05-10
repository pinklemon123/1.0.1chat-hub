import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../services/post_service.dart';
import '../services/user_service.dart';
import '../widgets/profile_showcase.dart';
import 'post_detail_page.dart';
import 'profile/edit_profile_sheet.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  final _userService = const UserService();
  final _postService = const PostService();

  String? _bio;
  List<String>? _skills;
  Uint8List? _avatarBytes;
  Uint8List? _coverBytes;

  @override
  Widget build(BuildContext context) {
    final user = _userService.currentUser;
    final posts = _postService.postsByAuthor(user.id);

    return Scaffold(
      appBar: AppBar(title: const Text('我的')),
      body: ProfileShowcase(
        user: user,
        posts: posts,
        isCurrentUser: true,
        bio: _bio,
        skills: _skills,
        avatarBytes: _avatarBytes,
        coverBytes: _coverBytes,
        onPostTap: (post) {
          Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => PostDetailPage(post: post)),
          );
        },
        onPrimaryAction: _openEditSheet,
      ),
    );
  }

  Future<void> _openEditSheet() async {
    final user = _userService.currentUser;
    final result = await showModalBottomSheet<EditableProfileResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => EditProfileSheet(
        initialBio: _bio ?? user.bio,
        initialSkills: _skills ?? user.skills,
        initialAvatarBytes: _avatarBytes,
        initialCoverBytes: _coverBytes,
      ),
    );

    if (result == null || !mounted) {
      return;
    }
    setState(() {
      _bio = result.bio.isEmpty ? user.bio : result.bio;
      _skills = result.skills;
      _avatarBytes = result.avatarBytes;
      _coverBytes = result.coverBytes;
    });
  }
}
