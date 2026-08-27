enum NotificationCategory { request, salary, announcement, performance, asset, system }

class AppNotification {
  final String id;
  final String title;
  final String message;
  final DateTime timestamp;
  final NotificationCategory category;
  bool isRead;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timestamp,
    required this.category,
    this.isRead = false,
  });

  String get categoryName {
    switch (category) {
      case NotificationCategory.request:
        return 'Requests';
      case NotificationCategory.salary:
        return 'Payroll';
      case NotificationCategory.announcement:
        return 'Announcement';
      case NotificationCategory.performance:
        return 'Performance';
      case NotificationCategory.asset:
        return 'Asset';
      case NotificationCategory.system:
        return 'System';
    }
  }
}
