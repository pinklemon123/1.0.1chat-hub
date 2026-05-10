class TeamGroup {
  const TeamGroup({
    required this.eventTitle,
    required this.name,
    required this.summary,
    required this.missingRoles,
    required this.currentCount,
    required this.maxCount,
    required this.leader,
  });

  final String eventTitle;
  final String name;
  final String summary;
  final List<String> missingRoles;
  final int currentCount;
  final int maxCount;
  final String leader;

  bool get isFull => currentCount >= maxCount || missingRoles.isEmpty;
}
