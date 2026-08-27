class OKRGoal {
  final String id;
  final String title;
  final String category;
  double progress; // 0.0 to 1.0
  final DateTime dueDate;

  OKRGoal({
    required this.id,
    required this.title,
    required this.category,
    required this.progress,
    required this.dueDate,
  });
}

class PerformanceReview {
  final String id;
  final String empId;
  final String empName;
  final String reviewerName;
  final double score; // 1.0 to 5.0
  final String cycle; // e.g. "Q2 2026"
  final String feedback;
  final DateTime reviewDate;
  final List<OKRGoal> goals;

  PerformanceReview({
    required this.id,
    required this.empId,
    required this.empName,
    required this.reviewerName,
    required this.score,
    required this.cycle,
    required this.feedback,
    required this.reviewDate,
    required this.goals,
  });
}
