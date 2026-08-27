import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/user.dart';
import '../../providers/auth_provider.dart';
import '../../providers/hrms_provider.dart';
import '../../theme/app_colors.dart';
import '../employee_requests/requests_screen.dart';
import '../attendance/attendance_screen.dart';
import '../notifications/notifications_screen.dart';
import '../profile_settings/profile_settings_screen.dart';
import 'hr_dashboard_tab.dart';
import 'employee_dashboard_tab.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final hrms = Provider.of<HrmsProvider>(context);

    final isHr = auth.currentRole == UserRole.hr;

    final List<Widget> pages = [
      isHr ? const HrDashboardTab() : const EmployeeDashboardTab(),
      const RequestsScreen(),
      const AttendanceScreen(),
      const NotificationsScreen(),
      const ProfileSettingsScreen(),
    ];

    return Scaffold(
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 320),
        reverseDuration: const Duration(milliseconds: 220),
        switchInCurve: Curves.easeOutCubic,
        switchOutCurve: Curves.easeInCubic,
        transitionBuilder: (child, animation) {
          final slide = Tween<Offset>(
            begin: const Offset(0.04, 0),
            end: Offset.zero,
          ).animate(animation);
          return FadeTransition(
            opacity: animation,
            child: SlideTransition(position: slide, child: child),
          );
        },
        child: KeyedSubtree(
          key: ValueKey(_currentIndex),
          child: pages[_currentIndex],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: [
          const BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home, color: AppColors.primary),
            label: 'Home',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.assignment_outlined),
            activeIcon: Icon(Icons.assignment, color: AppColors.primary),
            label: 'Requests',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.access_time_outlined),
            activeIcon: Icon(
              Icons.access_time_filled,
              color: AppColors.primary,
            ),
            label: 'Attendance',
          ),
          BottomNavigationBarItem(
            icon: Badge(
              isLabelVisible: hrms.unreadNotificationCount > 0,
              label: Text('${hrms.unreadNotificationCount}'),
              backgroundColor: AppColors.error,
              child: const Icon(Icons.notifications_outlined),
            ),
            activeIcon: Badge(
              isLabelVisible: hrms.unreadNotificationCount > 0,
              label: Text('${hrms.unreadNotificationCount}'),
              backgroundColor: AppColors.error,
              child: const Icon(Icons.notifications, color: AppColors.primary),
            ),
            label: 'Notifications',
          ),
          const BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person, color: AppColors.primary),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
