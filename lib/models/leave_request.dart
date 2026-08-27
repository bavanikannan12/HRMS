enum RequestStatus { pending, approved, rejected, inProgress }

enum RequestType { leave, reimbursement, wfh, overtime, assetRequest, document }

class LeaveRequest {
  final String id;
  final String empId;
  final String empName;
  final RequestType type;
  final String title;
  final String description;
  final DateTime startDate;
  final DateTime endDate;
  final DateTime createdAt;
  RequestStatus status;
  String? hrRemarks;
  final double amount; // If reimbursement

  LeaveRequest({
    required this.id,
    required this.empId,
    required this.empName,
    required this.type,
    required this.title,
    required this.description,
    required this.startDate,
    required this.endDate,
    required this.createdAt,
    this.status = RequestStatus.pending,
    this.hrRemarks,
    this.amount = 0.0,
  });

  String get statusLabel {
    switch (status) {
      case RequestStatus.pending:
        return 'Pending';
      case RequestStatus.approved:
        return 'Approved';
      case RequestStatus.rejected:
        return 'Rejected';
      case RequestStatus.inProgress:
        return 'In Progress';
    }
  }

  String get typeLabel {
    switch (type) {
      case RequestType.leave:
        return 'Leave Request';
      case RequestType.reimbursement:
        return 'Expense Reimbursement';
      case RequestType.wfh:
        return 'Work From Home';
      case RequestType.overtime:
        return 'Overtime Claim';
      case RequestType.assetRequest:
        return 'Asset Request';
      case RequestType.document:
        return 'Document Request';
    }
  }
}
