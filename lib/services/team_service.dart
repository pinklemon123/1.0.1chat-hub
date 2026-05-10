import '../data/mock_team_groups.dart';
import '../models/team_group_model.dart';

class TeamService {
  const TeamService();

  List<TeamGroup> groupsForEvent(String eventTitle) {
    return MockTeamGroups.groups
        .where((group) => group.eventTitle == eventTitle)
        .toList();
  }
}
