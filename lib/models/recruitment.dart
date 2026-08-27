enum CandidateStage { applied, shortlisted, interview, selected, rejected }

class JobOpening {
  final String id;
  final String title;
  final String department;
  final String location;
  final int openings;
  final String experience;
  final String status; // Active, Closed
  final DateTime postedDate;

  JobOpening({
    required this.id,
    required this.title,
    required this.department,
    required this.location,
    required this.openings,
    required this.experience,
    this.status = 'Active',
    required this.postedDate,
  });
}

class Candidate {
  final String id;
  final String jobId;
  final String jobTitle;
  final String name;
  final String email;
  final String phone;
  final String experience;
  CandidateStage stage;
  final DateTime appliedDate;
  final String? interviewDate;
  final double rating;

  Candidate({
    required this.id,
    required this.jobId,
    required this.jobTitle,
    required this.name,
    required this.email,
    required this.phone,
    required this.experience,
    required this.stage,
    required this.appliedDate,
    this.interviewDate,
    this.rating = 4.0,
  });

  String get stageLabel {
    switch (stage) {
      case CandidateStage.applied:
        return 'Applied';
      case CandidateStage.shortlisted:
        return 'Shortlisted';
      case CandidateStage.interview:
        return 'Interview';
      case CandidateStage.selected:
        return 'Selected';
      case CandidateStage.rejected:
        return 'Rejected';
    }
  }
}
