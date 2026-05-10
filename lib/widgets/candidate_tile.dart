import 'package:flutter/material.dart';

import '../models/hub_models.dart';
import '../theme/app_theme.dart';
import 'hub_tag.dart';

class CandidateTile extends StatelessWidget {
  const CandidateTile({super.key, required this.candidate});

  final MatchCandidate candidate;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.softRed,
            child: Text(
              candidate.name.substring(0, 1),
              style: const TextStyle(
                color: AppTheme.primaryRed,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        candidate.name,
                        style: const TextStyle(fontWeight: FontWeight.w800),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.chipBg,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        '${candidate.score}%',
                        style: const TextStyle(
                          color: AppTheme.mutedText,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  candidate.reason,
                  style: const TextStyle(color: AppTheme.mutedText),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: candidate.skills.map(HubTag.new).toList(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
