enum UserRole { hr, employee }

class User {
  final String id;
  final String email;
  final String name;
  final UserRole role;
  final String avatarUrl;
  final String? employeeId;

  User({
    required this.id,
    required this.email,
    required this.name,
    required this.role,
    required this.avatarUrl,
    this.employeeId,
  });

  bool get isHr => role == UserRole.hr;
  bool get isEmployee => role == UserRole.employee;
}
