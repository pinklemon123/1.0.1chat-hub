import 'package:flutter/material.dart';

class CampusEvent {
  const CampusEvent({
    required this.title,
    required this.deadline,
    required this.status,
    required this.teamCount,
    required this.tags,
    required this.summary,
    required this.icon,
  });

  final String title;
  final String deadline;
  final String status;
  final int teamCount;
  final List<String> tags;
  final String summary;
  final IconData icon;
}
