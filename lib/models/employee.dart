class Employee {
  final String id;
  final String empId;
  final String firstName;
  final String lastName;
  final String email;
  final String phone;
  final String department;
  final String designation;
  final DateTime joiningDate;
  final String avatarUrl;
  final String status; // Active, On Leave, Resigned
  final String address;
  final String emergencyContact;
  final String bloodGroup;
  final double baseSalary;

  Employee({
    required this.id,
    required this.empId,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phone,
    required this.department,
    required this.designation,
    required this.joiningDate,
    required this.avatarUrl,
    this.status = 'Active',
    this.address = '123 Tech Park, Innovation Way',
    this.emergencyContact = '+1 555-0199',
    this.bloodGroup = 'O+',
    required this.baseSalary,
  });

  String get fullName => '$firstName $lastName';
}
