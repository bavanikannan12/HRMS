enum AttendanceStatus { present, late, halfDay, absent, onLeave }

class AttendanceRecord {
  final String id;
  final String empId;
  final String empName;
  final DateTime date;
  final DateTime? checkIn;
  final DateTime? checkOut;
  final double workingHours;
  final AttendanceStatus status;

  AttendanceRecord({
    required this.id,
    required this.empId,
    required this.empName,
    required this.date,
    this.checkIn,
    this.checkOut,
    required this.workingHours,
    required this.status,
  });

  String get statusLabel {
    switch (status) {
      case AttendanceStatus.present:
        return 'Present';
      case AttendanceStatus.late:
        return 'Late';
      case AttendanceStatus.halfDay:
        return 'Half Day';
      case AttendanceStatus.absent:
        return 'Absent';
      case AttendanceStatus.onLeave:
        return 'On Leave';
    }
  }
}
