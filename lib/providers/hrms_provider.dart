import 'dart:async';
import 'package:flutter/material.dart';
import '../models/employee.dart';
import '../models/leave_request.dart';
import '../models/salary.dart';
import '../models/recruitment.dart';
import '../models/asset.dart';
import '../models/attendance.dart';
import '../models/credential.dart';
import '../models/performance.dart';
import '../models/lms_ee.dart';
import '../models/app_notification.dart';
import '../services/mock_api_service.dart';

class HrmsProvider extends ChangeNotifier {
  List<Employee> _employees = [];
  List<LeaveRequest> _requests = [];
  List<Payslip> _payslips = [];
  List<JobOpening> _jobOpenings = [];
  List<Candidate> _candidates = [];
  List<CompanyAsset> _assets = [];
  List<AttendanceRecord> _attendanceLogs = [];
  List<EmployeeCredential> _credentials = [];
  PerformanceReview? _performanceReview;
  List<LMSCourse> _courses = [];
  List<Announcement> _announcements = [];
  List<Poll> _polls = [];
  List<AppNotification> _notifications = [];

  // Attendance Check-In Active Session Timer
  bool _isCheckedIn = false;
  DateTime? _checkInTime;
  Timer? _attendanceTimer;
  Duration _elapsedDuration = Duration.zero;

  HrmsProvider() {
    _loadInitialData();
  }

  void _loadInitialData() {
    _employees = MockApiService.getEmployees();
    _requests = MockApiService.getRequests();
    _payslips = MockApiService.getPayslips('EMP-2026-102');
    _jobOpenings = MockApiService.getJobOpenings();
    _candidates = MockApiService.getCandidates();
    _assets = MockApiService.getAssets();
    _attendanceLogs = MockApiService.getAttendanceLogs();
    _credentials = MockApiService.getCredentials('EMP-2026-102');
    _performanceReview = MockApiService.getPerformanceReview('EMP-2026-102');
    _courses = MockApiService.getCourses();
    _announcements = MockApiService.getAnnouncements();
    _polls = MockApiService.getPolls();
    _notifications = MockApiService.getNotifications();

    // Check if currently checked in today
    final todayLog = _attendanceLogs.firstWhere(
      (log) => log.empId == 'EMP-2026-102' && _isToday(log.date),
      orElse: () => AttendanceRecord(
        id: '',
        empId: '',
        empName: '',
        date: DateTime.now(),
        workingHours: 0,
        status: AttendanceStatus.absent,
      ),
    );

    if (todayLog.checkIn != null && todayLog.checkOut == null) {
      _isCheckedIn = true;
      _checkInTime = todayLog.checkIn;
      _startTimer();
    }
  }

  bool _isToday(DateTime date) {
    final now = DateTime.now();
    return date.year == now.year && date.month == now.month && date.day == now.day;
  }

  // Getters
  List<Employee> get employees => _employees;
  List<LeaveRequest> get requests => _requests;
  List<Payslip> get payslips => _payslips;
  List<JobOpening> get jobOpenings => _jobOpenings;
  List<Candidate> get candidates => _candidates;
  List<CompanyAsset> get assets => _assets;
  List<AttendanceRecord> get attendanceLogs => _attendanceLogs;
  List<EmployeeCredential> get credentials => _credentials;
  PerformanceReview? get performanceReview => _performanceReview;
  List<LMSCourse> get courses => _courses;
  List<Announcement> get announcements => _announcements;
  List<Poll> get polls => _polls;
  List<AppNotification> get notifications => _notifications;

  bool get isCheckedIn => _isCheckedIn;
  DateTime? get checkInTime => _checkInTime;
  Duration get elapsedDuration => _elapsedDuration;

  int get unreadNotificationCount => _notifications.where((n) => !n.isRead).length;

  // Module 1: Employee Details
  List<Employee> filterEmployees(String query, String department) {
    return _employees.where((emp) {
      final matchesQuery = emp.fullName.toLowerCase().contains(query.toLowerCase()) ||
          emp.empId.toLowerCase().contains(query.toLowerCase()) ||
          emp.designation.toLowerCase().contains(query.toLowerCase());
      final matchesDept = department.isEmpty || department == 'All' || emp.department == department;
      return matchesQuery && matchesDept;
    }).toList();
  }

  // Module 2: Requests Actions
  void createRequest(LeaveRequest newReq) {
    _requests.insert(0, newReq);
    _notifications.insert(
      0,
      AppNotification(
        id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
        title: 'New Request Created',
        message: 'Your ${newReq.typeLabel} has been submitted successfully.',
        timestamp: DateTime.now(),
        category: NotificationCategory.request,
      ),
    );
    notifyListeners();
  }

  void updateRequestStatus(String reqId, RequestStatus status, String remarks) {
    final index = _requests.indexWhere((r) => r.id == reqId);
    if (index != -1) {
      _requests[index].status = status;
      _requests[index].hrRemarks = remarks;
      _notifications.insert(
        0,
        AppNotification(
          id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
          title: 'Request Status Updated',
          message: 'Request ${reqId} updated to ${status.name.toUpperCase()}. Remarks: $remarks',
          timestamp: DateTime.now(),
          category: NotificationCategory.request,
        ),
      );
      notifyListeners();
    }
  }

  // Module 4: Recruitment Actions
  void addJobOpening(JobOpening job) {
    _jobOpenings.insert(0, job);
    notifyListeners();
  }

  void updateCandidateStage(String candidateId, CandidateStage newStage) {
    final index = _candidates.indexWhere((c) => c.id == candidateId);
    if (index != -1) {
      _candidates[index].stage = newStage;
      notifyListeners();
    }
  }

  // Module 5: Assets Actions
  void addAsset(CompanyAsset asset) {
    _assets.insert(0, asset);
    notifyListeners();
  }

  void assignAsset(String assetId, String empId, String empName) {
    final index = _assets.indexWhere((a) => a.id == assetId);
    if (index != -1) {
      _assets[index].status = AssetStatus.assigned;
      _assets[index].assignedToEmpId = empId;
      _assets[index].assignedToEmpName = empName;
      _assets[index].assignedDate = DateTime.now();
      notifyListeners();
    }
  }

  void returnAsset(String assetId) {
    final index = _assets.indexWhere((a) => a.id == assetId);
    if (index != -1) {
      _assets[index].status = AssetStatus.available;
      _assets[index].assignedToEmpId = null;
      _assets[index].assignedToEmpName = null;
      notifyListeners();
    }
  }

  // Module 6: Attendance Actions & Live Timer
  void toggleCheckIn() {
    if (_isCheckedIn) {
      // Check Out
      _isCheckedIn = false;
      _attendanceTimer?.cancel();
      final now = DateTime.now();
      final index = _attendanceLogs.indexWhere((log) => log.empId == 'EMP-2026-102' && _isToday(log.date));
      if (index != -1) {
        final hours = now.difference(_attendanceLogs[index].checkIn ?? now).inMinutes / 60.0;
        _attendanceLogs[index] = AttendanceRecord(
          id: _attendanceLogs[index].id,
          empId: 'EMP-2026-102',
          empName: 'Alex Rivera',
          date: _attendanceLogs[index].date,
          checkIn: _attendanceLogs[index].checkIn,
          checkOut: now,
          workingHours: hours,
          status: AttendanceStatus.present,
        );
      }
    } else {
      // Check In
      _isCheckedIn = true;
      _checkInTime = DateTime.now();
      _elapsedDuration = Duration.zero;
      _startTimer();
      _attendanceLogs.insert(
        0,
        AttendanceRecord(
          id: 'ATT-${DateTime.now().millisecondsSinceEpoch}',
          empId: 'EMP-2026-102',
          empName: 'Alex Rivera',
          date: DateTime.now(),
          checkIn: _checkInTime,
          workingHours: 0.0,
          status: AttendanceStatus.present,
        ),
      );
    }
    notifyListeners();
  }

  void _startTimer() {
    _attendanceTimer?.cancel();
    _attendanceTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_checkInTime != null) {
        _elapsedDuration = DateTime.now().difference(_checkInTime!);
        notifyListeners();
      }
    });
  }

  // Module 7: Credentials Actions
  void uploadCredential(EmployeeCredential doc) {
    _credentials.insert(0, doc);
    notifyListeners();
  }

  // Module 8: Performance Actions
  void updatePerformanceGoalProgress(String goalId, double progress) {
    if (_performanceReview != null) {
      final goalIndex = _performanceReview!.goals.indexWhere((g) => g.id == goalId);
      if (goalIndex != -1) {
        _performanceReview!.goals[goalIndex].progress = progress;
        notifyListeners();
      }
    }
  }

  void addPerformanceReview(PerformanceReview review) {
    _performanceReview = review;
    notifyListeners();
  }

  // Module 9: LMS & Engagement Actions
  void updateCourseProgress(String courseId, int completed) {
    final index = _courses.indexWhere((c) => c.id == courseId);
    if (index != -1) {
      _courses[index].completedModules = completed;
      notifyListeners();
    }
  }

  void addAnnouncement(Announcement ann) {
    _announcements.insert(0, ann);
    _notifications.insert(
      0,
      AppNotification(
        id: 'NOTIF-${DateTime.now().millisecondsSinceEpoch}',
        title: ann.title,
        message: ann.content,
        timestamp: DateTime.now(),
        category: NotificationCategory.announcement,
      ),
    );
    notifyListeners();
  }

  void votePoll(String pollId, String optionId) {
    final pollIndex = _polls.indexWhere((p) => p.id == pollId);
    if (pollIndex != -1) {
      final poll = _polls[pollIndex];
      final optIndex = poll.options.indexWhere((o) => o.id == optionId);
      if (optIndex != -1) {
        poll.options[optIndex].votes += 1;
        poll.userVotedOptionId = optionId;
        notifyListeners();
      }
    }
  }

  // Module 11: Notifications Actions
  void markNotificationAsRead(String notifId) {
    final index = _notifications.indexWhere((n) => n.id == notifId);
    if (index != -1) {
      _notifications[index].isRead = true;
      notifyListeners();
    }
  }

  void markAllNotificationsAsRead() {
    for (var n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _attendanceTimer?.cancel();
    super.dispose();
  }
}
