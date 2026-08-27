import 'package:flutter/material.dart';
import '../../models/employee.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/status_chip.dart';

class EmployeeProfileScreen extends StatelessWidget {
  final Employee employee;

  const EmployeeProfileScreen({super.key, required this.employee});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Employee Profile'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Profile Header Card
            CustomCard(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                    child: Text(
                      employee.firstName[0],
                      style: const TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    employee.fullName,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${employee.designation} • ${employee.department}',
                    style: theme.textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  StatusChip(label: employee.status),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Tabs / Section 1: Employment Details
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Employment Information',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const Divider(height: 24),
                  _buildProfileRow('Employee ID', employee.empId, Icons.badge_outlined),
                  _buildProfileRow('Department', employee.department, Icons.business_outlined),
                  _buildProfileRow('Designation', employee.designation, Icons.work_outline),
                  _buildProfileRow(
                    'Joining Date',
                    '${employee.joiningDate.day}/${employee.joiningDate.month}/${employee.joiningDate.year}',
                    Icons.calendar_today_outlined,
                  ),
                  _buildProfileRow(
                    'Base Monthly Salary',
                    '\$${employee.baseSalary.toStringAsFixed(2)}',
                    Icons.attach_money_outlined,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Section 2: Contact & Personal
            CustomCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Personal & Contact Details',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                  const Divider(height: 24),
                  _buildProfileRow('Email Address', employee.email, Icons.email_outlined),
                  _buildProfileRow('Phone Number', employee.phone, Icons.phone_outlined),
                  _buildProfileRow('Work Location', employee.address, Icons.location_on_outlined),
                  _buildProfileRow('Blood Group', employee.bloodGroup, Icons.local_hospital_outlined),
                  _buildProfileRow(
                    'Emergency Contact',
                    employee.emergencyContact,
                    Icons.contact_phone_outlined,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileRow(String title, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
