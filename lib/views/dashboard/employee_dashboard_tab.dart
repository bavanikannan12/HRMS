import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/attendance_timer_widget.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/animated_reveal.dart';
import '../employee_requests/requests_screen.dart';
import '../salary/salary_screen.dart';
import '../assets/assets_screen.dart';
import '../attendance/attendance_screen.dart';
import '../performance/performance_screen.dart';
import '../lms_ee/lms_ee_screen.dart';
import '../credentials/credentials_screen.dart';

class EmployeeDashboardTab extends StatelessWidget {
  const EmployeeDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = Provider.of<AuthProvider>(context);
    final hrms = Provider.of<HrmsProvider>(context);

    final user = auth.currentUser;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Profile Greeting Card
          AnimatedReveal(
            child: CustomCard(
              backgroundColor: theme.brightness == Brightness.dark
                  ? AppColors.darkSurface
                  : AppColors.primary.withValues(alpha: 0.08),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                    child: Text(
                      (user?.name ?? 'E')[0],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Good day, ${user?.name ?? "Employee"} 👋',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Senior Mobile Developer • Engineering',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 16),

          // Attendance Quick Check-In / Check-Out Widget
          const AnimatedReveal(
            delay: Duration(milliseconds: 80),
            child: AttendanceTimerWidget(),
          ),

          const SizedBox(height: 20),

          // Quick Stats Cards Row
          AnimatedReveal(
            delay: const Duration(milliseconds: 160),
            child: Row(
              children: [
                Expanded(
                  child: CustomCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.beach_access_outlined,
                          color: AppColors.primary,
                          size: 20,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          '14 Days',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'Leaves Balance',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: CustomCard(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(
                          Icons.star_outline,
                          color: Colors.amber,
                          size: 20,
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          '4.8 / 5.0',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text('Performance', style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Employee Quick Actions Grid
          const AnimatedReveal(
            delay: Duration(milliseconds: 240),
            child: Text('Quick Access Shortcuts'),
          ),
          AnimatedReveal(
            delay: const Duration(milliseconds: 280),
            child: GridView.count(
              crossAxisCount: MediaQuery.sizeOf(context).width < 380 ? 2 : 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
              children: [
                _buildShortcut(
                  context,
                  'My Requests',
                  Icons.assignment_outlined,
                  const RequestsScreen(),
                ),
                _buildShortcut(
                  context,
                  'My Payslip',
                  Icons.payments_outlined,
                  const SalaryScreen(),
                ),
                _buildShortcut(
                  context,
                  'My Assets',
                  Icons.devices_outlined,
                  const AssetsScreen(),
                ),
                _buildShortcut(
                  context,
                  'Attendance',
                  Icons.calendar_month_outlined,
                  const AttendanceScreen(),
                ),
                _buildShortcut(
                  context,
                  'Documents',
                  Icons.folder_outlined,
                  const CredentialsScreen(),
                ),
                _buildShortcut(
                  context,
                  'Performance',
                  Icons.analytics_outlined,
                  const PerformanceScreen(),
                ),
                _buildShortcut(
                  context,
                  'Training LMS',
                  Icons.school_outlined,
                  const LmsEeScreen(),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          const SizedBox(height: 20),

          // Recent Announcements Feed
          if (hrms.announcements.isNotEmpty) ...[
            Text(
              'Recent Announcements',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            AnimatedReveal(
              delay: const Duration(milliseconds: 360),
              child: CustomCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(
                          Icons.campaign_outlined,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            hrms.announcements.first.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      hrms.announcements.first.content,
                      style: theme.textTheme.bodyMedium,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildShortcut(
    BuildContext context,
    String title,
    IconData icon,
    Widget targetScreen,
  ) {
    final theme = Theme.of(context);
    return CustomCard(
      padding: const EdgeInsets.all(8),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => targetScreen),
        );
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 6),
          Text(
            title,
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
