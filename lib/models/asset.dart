enum AssetStatus { assigned, available, inRepair, retired }

class CompanyAsset {
  final String id;
  final String tagId; // e.g. "AST-2026-042"
  final String name;
  final String category; // Laptop, Mobile, ID Card, Accessories, Monitor
  final String serialNumber;
  AssetStatus status;
  String? assignedToEmpId;
  String? assignedToEmpName;
  DateTime? assignedDate;
  final String condition; // New, Good, Fair

  CompanyAsset({
    required this.id,
    required this.tagId,
    required this.name,
    required this.category,
    required this.serialNumber,
    required this.status,
    this.assignedToEmpId,
    this.assignedToEmpName,
    this.assignedDate,
    this.condition = 'Good',
  });

  String get statusLabel {
    switch (status) {
      case AssetStatus.assigned:
        return 'Assigned';
      case AssetStatus.available:
        return 'Available';
      case AssetStatus.inRepair:
        return 'In Repair';
      case AssetStatus.retired:
        return 'Retired';
    }
  }
}
