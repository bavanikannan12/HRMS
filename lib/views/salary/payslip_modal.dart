import 'package:flutter/material.dart';
import '../../models/salary.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';

class PayslipModal extends StatelessWidget {
  final Payslip payslip;

  const PayslipModal({super.key, required this.payslip});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final b = payslip.breakdown;

    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'OFFICIAL PAYSLIP',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    payslip.monthYear,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const Divider(height: 24),

          // Employee Info Box
          CustomCard(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(b.empName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('ID: ${b.empId}', style: const TextStyle(fontSize: 12, color: Colors.grey)),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.success.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    payslip.status,
                    style: const TextStyle(
                      color: AppColors.success,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Breakdown Table
          const Text('Earnings', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary)),
          _buildRow('Basic Salary', '\$${b.basicPay.toStringAsFixed(2)}'),
          _buildRow('House Rent Allowance (HRA)', '\$${b.hra.toStringAsFixed(2)}'),
          _buildRow('Special Allowance', '\$${b.specialAllowance.toStringAsFixed(2)}'),
          const Divider(),
          _buildRow('Gross Earnings', '\$${b.grossEarnings.toStringAsFixed(2)}', isBold: true),

          const SizedBox(height: 12),

          const Text('Deductions', style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.error)),
          _buildRow('Provident Fund (PF)', '-\$${b.pfDeduction.toStringAsFixed(2)}'),
          _buildRow('Income Tax (TDS)', '-\$${b.taxDeduction.toStringAsFixed(2)}'),
          _buildRow('Health Insurance', '-\$${b.healthInsurance.toStringAsFixed(2)}'),
          const Divider(),
          _buildRow('Total Deductions', '-\$${b.totalDeductions.toStringAsFixed(2)}', isBold: true),

          const SizedBox(height: 16),

          // Net Salary Banner
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'NET TAKE-HOME SALARY',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                ),
                Text(
                  '\$${b.netSalary.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Downloading Payslip PDF... Saved to Downloads!'),
                    backgroundColor: AppColors.success,
                  ),
                );
              },
              icon: const Icon(Icons.download, color: Colors.white),
              label: const Text('DOWNLOAD PAYSLIP PDF'),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildRow(String title, String val, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          Text(
            val,
            style: TextStyle(
              fontSize: 13,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }
}
