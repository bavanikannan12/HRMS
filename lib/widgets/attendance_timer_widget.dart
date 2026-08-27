import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/hrms_provider.dart';
import '../theme/app_colors.dart';
import 'custom_card.dart';

class AttendanceTimerWidget extends StatelessWidget {
  const AttendanceTimerWidget({super.key});

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final hours = twoDigits(duration.inHours);
    final minutes = twoDigits(duration.inMinutes.remainder(60));
    final seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$hours:$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hrms = Provider.of<HrmsProvider>(context);

    return CustomCard(
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    hrms.isCheckedIn ? 'Currently Checked In' : 'Not Checked In',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    hrms.isCheckedIn
                        ? 'Session active since ${_formatTime(hrms.checkInTime)}'
                        : 'Tap check-in to begin recording today\'s hours.',
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: hrms.isCheckedIn
                      ? AppColors.success.withOpacity(0.15)
                      : AppColors.darkTextMuted.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  hrms.isCheckedIn ? 'ACTIVE' : 'OFFLINE',
                  style: TextStyle(
                    color: hrms.isCheckedIn ? AppColors.success : AppColors.darkTextMuted,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(vertical: 16),
            decoration: BoxDecoration(
              color: theme.brightness == Brightness.dark
                  ? AppColors.darkBackground
                  : AppColors.lightSurfaceVariant,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  hrms.isCheckedIn ? _formatDuration(hrms.elapsedDuration) : '00:00:00',
                  style: theme.textTheme.displayLarge?.copyWith(
                    fontSize: 36,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                    color: hrms.isCheckedIn ? AppColors.primary : theme.textTheme.displayLarge?.color,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'WORKING HOURS TODAY',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: theme.textTheme.bodySmall?.color,
                    letterSpacing: 1.2,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton.icon(
              onPressed: () => hrms.toggleCheckIn(),
              style: ElevatedButton.styleFrom(
                backgroundColor: hrms.isCheckedIn ? AppColors.error : AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: Icon(
                hrms.isCheckedIn ? Icons.logout : Icons.login,
                size: 20,
              ),
              label: Text(
                hrms.isCheckedIn ? 'CHECK OUT NOW' : 'CHECK IN NOW',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime? dt) {
    if (dt == null) return '--:--';
    final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
    final ampm = dt.hour >= 12 ? 'PM' : 'AM';
    final min = dt.minute.toString().padLeft(2, '0');
    return '$hour:$min $ampm';
  }
}
