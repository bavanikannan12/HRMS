class SalaryBreakdown {
  final String empId;
  final String empName;
  final String monthYear; // e.g. "August 2026"
  final double basicPay;
  final double hra;
  final double specialAllowance;
  final double pfDeduction;
  final double taxDeduction;
  final double healthInsurance;

  SalaryBreakdown({
    required this.empId,
    required this.empName,
    required this.monthYear,
    required this.basicPay,
    required this.hra,
    required this.specialAllowance,
    required this.pfDeduction,
    required this.taxDeduction,
    required this.healthInsurance,
  });

  double get grossEarnings => basicPay + hra + specialAllowance;
  double get totalDeductions => pfDeduction + taxDeduction + healthInsurance;
  double get netSalary => grossEarnings - totalDeductions;
}

class Payslip {
  final String id;
  final String monthYear;
  final DateTime payDate;
  final SalaryBreakdown breakdown;
  final String status; // Processed, Paid, Pending

  Payslip({
    required this.id,
    required this.monthYear,
    required this.payDate,
    required this.breakdown,
    this.status = 'Paid',
  });
}
