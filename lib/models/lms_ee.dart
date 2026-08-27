class LMSCourse {
  final String id;
  final String title;
  final String category;
  final String duration;
  final int totalModules;
  int completedModules;
  final String instructor;
  final String thumbnailUrl;

  LMSCourse({
    required this.id,
    required this.title,
    required this.category,
    required this.duration,
    required this.totalModules,
    required this.completedModules,
    required this.instructor,
    required this.thumbnailUrl,
  });

  double get progress => totalModules == 0 ? 0.0 : completedModules / totalModules;
  bool get isCompleted => completedModules >= totalModules;
}

class Announcement {
  final String id;
  final String title;
  final String content;
  final String author;
  final DateTime date;
  final String category; // General, HR Update, Event, Safety

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    required this.author,
    required this.date,
    this.category = 'General',
  });
}

class PollOption {
  final String id;
  final String optionText;
  int votes;

  PollOption({
    required this.id,
    required this.optionText,
    this.votes = 0,
  });
}

class Poll {
  final String id;
  final String question;
  final List<PollOption> options;
  final DateTime expiresAt;
  String? userVotedOptionId;

  Poll({
    required this.id,
    required this.question,
    required this.options,
    required this.expiresAt,
    this.userVotedOptionId,
  });

  int get totalVotes => options.fold(0, (sum, item) => sum + item.votes);
}
