enum DocStatus { verified, pending, expired, rejected }

class EmployeeCredential {
  final String id;
  final String empId;
  final String documentName;
  final String documentType; // ID Proof, Qualification, Contract, Certificate
  final DateTime uploadDate;
  final DateTime? expiryDate;
  final String fileSize;
  DocStatus status;

  EmployeeCredential({
    required this.id,
    required this.empId,
    required this.documentName,
    required this.documentType,
    required this.uploadDate,
    this.expiryDate,
    required this.fileSize,
    this.status = DocStatus.verified,
  });

  String get statusLabel {
    switch (status) {
      case DocStatus.verified:
        return 'Verified';
      case DocStatus.pending:
        return 'Pending Verification';
      case DocStatus.expired:
        return 'Expired';
      case DocStatus.rejected:
        return 'Rejected';
    }
  }
}
