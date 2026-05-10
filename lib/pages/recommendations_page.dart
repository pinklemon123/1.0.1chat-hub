import 'package:flutter/material.dart';

import '../services/match_service.dart';
import '../services/user_service.dart';
import '../widgets/candidate_tile.dart';
import 'user_profile_page.dart';

class RecommendationsPage extends StatelessWidget {
  const RecommendationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    const matchService = MatchService();
    const userService = UserService();

    return Scaffold(
      appBar: AppBar(title: const Text('推荐队友')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: matchService
            .listCandidates()
            .map(
              (candidate) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GestureDetector(
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => UserProfilePage(
                          user: userService.userById(candidate.userId),
                        ),
                      ),
                    );
                  },
                  child: CandidateTile(candidate: candidate),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}
