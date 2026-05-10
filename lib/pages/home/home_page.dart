import 'package:flutter/material.dart';

import '../../services/post_service.dart';
import '../../services/taxonomy_service.dart';
import '../../services/user_service.dart';
import '../events_page.dart';
import '../post_detail_page.dart';
import '../user_profile_page.dart';
import 'widgets/home_banner.dart';
import 'widgets/home_header.dart';
import 'widgets/home_search_bar.dart';
import 'widgets/home_tag_switcher.dart';
import 'widgets/post_feed.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _postService = const PostService();
  final _taxonomyService = const TaxonomyService();
  final _userService = const UserService();

  String _category = '全部';
  String _board = '全部';
  String _feed = '最新';
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final posts = _postService.listPosts(
      category: _category,
      board: _board,
      feed: _feed,
      query: _query,
    );
    final boardValues = _taxonomyService.boardsFor(_category);

    return Scaffold(
      appBar: HomeHeader(
        onEventsTap: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute<void>(builder: (_) => const EventsPage()));
        },
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        children: [
          HomeBanner(items: _postService.spotlightItems()),
          const SizedBox(height: 16),
          HomeSearchBar(onChanged: (value) => setState(() => _query = value)),
          const SizedBox(height: 14),
          HomeTagSwitcher(
            values: _taxonomyService.categoryTabs,
            selected: _category,
            onSelected: (value) {
              setState(() {
                _category = value;
                _board = '全部';
              });
            },
          ),
          if (boardValues.isNotEmpty) ...[
            const SizedBox(height: 10),
            HomeTagSwitcher(
              values: boardValues.toSet().toList(),
              selected: _board,
              onSelected: (value) => setState(() => _board = value),
            ),
          ],
          const SizedBox(height: 10),
          HomeTagSwitcher(
            values: _taxonomyService.feedTabs,
            selected: _feed,
            onSelected: (value) => setState(() => _feed = value),
          ),
          const SizedBox(height: 24),
          PostFeed(
            posts: posts,
            onPostTap: (post) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => PostDetailPage(post: post),
                ),
              );
            },
            onAuthorTap: (post) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => UserProfilePage(
                    user: _userService.userById(post.authorId),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
