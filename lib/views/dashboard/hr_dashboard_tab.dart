import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../../widgets/custom_card.dart';
import '../../widgets/metric_card.dart';
import '../../widgets/animated_reveal.dart';
import '../employee_details/employee_list_screen.dart';
import '../employee_requests/requests_screen.dart';
import '../recruitment/recruitment_screen.dart';
import '../assets/assets_screen.dart';
import '../attendance/attendance_screen.dart';
import '../salary/salary_screen.dart';
import '../credentials/credentials_screen.dart';
import '../performance/performance_screen.dart';
import '../lms_ee/lms_ee_screen.dart';

class HrDashboardTab extends StatelessWidget {
  const HrDashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final auth = Provider.of<AuthProvider>(context);
    final hrms = Provider.of<HrmsProvider>(context);

    final pendingRequests = hrms.requests
        .where((r) => r.statusLabel == 'Pending')
        .length;
    final totalEmp = hrms.employees.length;
    final activeJobs = hrms.jobOpenings.length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HR Welcome Banner
          AnimatedReveal(
            child: CustomCard(
              backgroundColor: theme.brightness == Brightness.dark
                  ? AppColors.darkSurface
                  : AppColors.primary.withValues(alpha: 0.08),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                    child: Text(
                      (auth.currentUser?.name ?? 'H')[0],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Welcome, ${auth.currentUser?.name} 👋',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'HR & Operations Administrative Dashboard',
                          style: TextStyle(fontSize: 12, color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Key HR Statistics Cards Grid
          Text(
            'Core Metrics Overview',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          AnimatedReveal(
            delay: const Duration(milliseconds: 140),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [
                MetricCard(
                  title: 'Total Employees',
                  value: '$totalEmp Staff',
                  icon: Icons.people_alt_outlined,
                  iconColor: AppColors.primary,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const EmployeeListScreen(),
                      ),
                    );
                  },
                ),
                MetricCard(
                  title: 'Present Today',
                  value: '${totalEmp - 1} / $totalEmp',
                  icon: Icons.check_circle_outline,
                  iconColor: AppColors.success,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AttendanceScreen(),
                      ),
                    );
                  },
                ),
                MetricCard(
                  title: 'Pending Requests',
                  value: '$pendingRequests Requests',
                  icon: Icons.pending_actions_outlined,
                  iconColor: AppColors.warning,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RequestsScreen()),
                    );
                  },
                ),
                MetricCard(
                  title: 'Active Job Openings',
                  value: '$activeJobs Roles',
                  icon: Icons.work_outline,
                  iconColor: AppColors.secondary,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const RecruitmentScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // All HRMS Modules Quick Access Grid
          Text(
            'HRMS Modules Management',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),

          AnimatedReveal(
            delay: const Duration(milliseconds: 260),
            child: GridView.count(
              crossAxisCount: MediaQuery.sizeOf(context).width < 380 ? 2 : 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1.0,
              children: [
                _buildModuleShortcut(
                  context,
                  'Employees',
                  Icons.badge_outlined,
                  const EmployeeListScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Requests',
                  Icons.assignment_outlined,
                  const RequestsScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Payroll',
                  Icons.payments_outlined,
                  const SalaryScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Recruitment',
                  Icons.person_search_outlined,
                  const RecruitmentScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Assets',
                  Icons.devices_outlined,
                  const AssetsScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Attendance',
                  Icons.event_available_outlined,
                  const AttendanceScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Credentials',
                  Icons.folder_shared_outlined,
                  const CredentialsScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'Performance',
                  Icons.analytics_outlined,
                  const PerformanceScreen(),
                ),
                _buildModuleShortcut(
                  context,
                  'LMS & EE',
                  Icons.school_outlined,
                  const LmsEeScreen(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildModuleShortcut(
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
          Icon(icon, color: AppColors.primary, size: 26),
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
