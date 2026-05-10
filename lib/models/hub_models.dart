class Post {
  const Post({
    required this.id,
    required this.title,
    required this.type,
    required this.authorId,
    required this.author,
    required this.category,
    required this.board,
    required this.summary,
    required this.imageLabel,
    required this.tags,
    required this.missingSkills,
    required this.openSlots,
    required this.heat,
    required this.status,
    required this.createdAt,
    required this.comments,
  });

  final String id;
  final String title;
  final String type;
  final String authorId;
  final String author;
  final String category;
  final String board;
  final String summary;
  final String imageLabel;
  final List<String> tags;
  final List<String> missingSkills;
  final int openSlots;
  final int heat;
  final String status;
  final String createdAt;
  final List<PostComment> comments;
}

class PostComment {
  const PostComment({
    required this.author,
    required this.content,
    required this.time,
  });

  final String author;
  final String content;
  final String time;
}

class PortfolioProject {
  const PortfolioProject({
    required this.title,
    required this.summary,
    required this.tags,
    required this.status,
    required this.links,
    required this.needs,
  });

  final String title;
  final String summary;
  final List<String> tags;
  final String status;
  final List<String> links;
  final List<String> needs;
}

class HubUser {
  const HubUser({
    required this.id,
    required this.name,
    required this.realName,
    required this.schoolId,
    required this.college,
    required this.direction,
    required this.intro,
    required this.bio,
    required this.skills,
    required this.contact,
    required this.status,
    required this.projects,
  });

  final String id;
  final String name;
  final String realName;
  final String schoolId;
  final String college;
  final String direction;
  final String intro;
  final String bio;
  final List<String> skills;
  final String contact;
  final String status;
  final List<PortfolioProject> projects;
}

class HubNotification {
  const HubNotification({
    required this.title,
    required this.body,
    required this.type,
    required this.time,
    required this.unread,
  });

  final String title;
  final String body;
  final String type;
  final String time;
  final bool unread;
}

class MatchCandidate {
  const MatchCandidate({
    required this.userId,
    required this.name,
    required this.reason,
    required this.skills,
    required this.score,
  });

  final String userId;
  final String name;
  final String reason;
  final List<String> skills;
  final int score;
}

class Spotlight {
  const Spotlight({
    required this.title,
    required this.subtitle,
    required this.label,
  });

  final String title;
  final String subtitle;
  final String label;
}

class ChatMessage {
  const ChatMessage({
    required this.sender,
    required this.content,
    required this.time,
    required this.mine,
  });

  final String sender;
  final String content;
  final String time;
  final bool mine;
}
