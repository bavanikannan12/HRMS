import '../models/user.dart';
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

class MockApiService {
  // Pre-configured Users
  static final User hrUser = User(
    id: 'USR-HR-001',
    email: 'hr.admin@company.com',
    name: 'Sarah Jenkins',
    role: UserRole.hr,
    avatarUrl: 'https://i.pravatar.cc/150?img=47',
  );

  static final User employeeUser = User(
    id: 'USR-EMP-102',
    email: 'alex.rivera@company.com',
    name: 'Alex Rivera',
    role: UserRole.employee,
    avatarUrl: 'https://i.pravatar.cc/150?img=12',
    employeeId: 'EMP-2026-102',
  );

  static Future<User?> authenticate({
    required String identifier,
    required String password,
    required UserRole role,
  }) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final requestedUser = role == UserRole.hr ? hrUser : employeeUser;
    final normalizedIdentifier = identifier.trim().toLowerCase();
    final identifierMatches =
        normalizedIdentifier == requestedUser.email.toLowerCase() ||
        normalizedIdentifier == requestedUser.employeeId?.toLowerCase();

    if (!identifierMatches || password != 'password123') {
      return null;
    }

    return requestedUser;
  }

  // Initial Employees Dataset
  static List<Employee> getEmployees() {
    return [
      Employee(
        id: 'EMP-102',
        empId: 'EMP-2026-102',
        firstName: 'Alex',
        lastName: 'Rivera',
        email: 'alex.rivera@company.com',
        phone: '+1 (555) 014-2831',
        department: 'Engineering',
        designation: 'Senior Mobile Developer',
        joiningDate: DateTime(2023, 3, 15),
        avatarUrl: 'https://i.pravatar.cc/150?img=12',
        baseSalary: 8500.0,
      ),
      Employee(
        id: 'EMP-101',
        empId: 'EMP-2026-101',
        firstName: 'Sarah',
        lastName: 'Jenkins',
        email: 'hr.admin@company.com',
        phone: '+1 (555) 018-9920',
        department: 'Human Resources',
        designation: 'HR Manager',
        joiningDate: DateTime(2021, 6, 1),
        avatarUrl: 'https://i.pravatar.cc/150?img=47',
        baseSalary: 9200.0,
      ),
      Employee(
        id: 'EMP-103',
        empId: 'EMP-2026-103',
        firstName: 'Michael',
        lastName: 'Chen',
        email: 'michael.chen@company.com',
        phone: '+1 (555) 019-3344',
        department: 'Product',
        designation: 'Product Lead',
        joiningDate: DateTime(2022, 1, 10),
        avatarUrl: 'https://i.pravatar.cc/150?img=60',
        baseSalary: 9800.0,
      ),
      Employee(
        id: 'EMP-104',
        empId: 'EMP-2026-104',
        firstName: 'Emily',
        lastName: 'Watson',
        email: 'emily.watson@company.com',
        phone: '+1 (555) 012-7788',
        department: 'Marketing',
        designation: 'Growth Specialist',
        joiningDate: DateTime(2024, 2, 1),
        avatarUrl: 'https://i.pravatar.cc/150?img=32',
        baseSalary: 7200.0,
      ),
      Employee(
        id: 'EMP-105',
        empId: 'EMP-2026-105',
        firstName: 'David',
        lastName: 'Kim',
        email: 'david.kim@company.com',
        phone: '+1 (555) 016-5544',
        department: 'Engineering',
        designation: 'Backend Architect',
        joiningDate: DateTime(2022, 9, 20),
        avatarUrl: 'https://i.pravatar.cc/150?img=68',
        baseSalary: 10500.0,
      ),
    ];
  }

  // Initial Requests
  static List<LeaveRequest> getRequests() {
    return [
      LeaveRequest(
        id: 'REQ-501',
        empId: 'EMP-2026-102',
        empName: 'Alex Rivera',
        type: RequestType.leave,
        title: 'Annual Family Vacation Leave',
        description:
            'Requesting 3 days of paid annual leave for family travel.',
        startDate: DateTime.now().add(const Duration(days: 5)),
        endDate: DateTime.now().add(const Duration(days: 8)),
        createdAt: DateTime.now().subtract(const Duration(days: 2)),
        status: RequestStatus.pending,
      ),
      LeaveRequest(
        id: 'REQ-502',
        empId: 'EMP-2026-104',
        empName: 'Emily Watson',
        type: RequestType.reimbursement,
        title: 'Client Conference Travel Expenses',
        description: 'Flight and hotel receipts attached for Q3 Growth Expo.',
        startDate: DateTime.now().subtract(const Duration(days: 4)),
        endDate: DateTime.now().subtract(const Duration(days: 4)),
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
        status: RequestStatus.approved,
        hrRemarks: 'Verified and forwarded to finance for payout.',
        amount: 450.0,
      ),
      LeaveRequest(
        id: 'REQ-503',
        empId: 'EMP-2026-103',
        empName: 'Michael Chen',
        type: RequestType.wfh,
        title: 'Work From Home Request',
        description: 'Home internet upgrade maintenance day.',
        startDate: DateTime.now().add(const Duration(days: 1)),
        endDate: DateTime.now().add(const Duration(days: 1)),
        createdAt: DateTime.now().subtract(const Duration(hours: 5)),
        status: RequestStatus.inProgress,
        hrRemarks: 'Under review by line manager.',
      ),
      LeaveRequest(
        id: 'REQ-504',
        empId: 'EMP-2026-102',
        empName: 'Alex Rivera',
        type: RequestType.overtime,
        title: 'Mobile Release Overtime Claim',
        description: '4 hours extra effort spent on emergency Hotfix 2.1.',
        startDate: DateTime.now().subtract(const Duration(days: 6)),
        endDate: DateTime.now().subtract(const Duration(days: 6)),
        createdAt: DateTime.now().subtract(const Duration(days: 5)),
        status: RequestStatus.approved,
        hrRemarks: 'Approved for 1.5x overtime multiplier.',
        amount: 180.0,
      ),
    ];
  }

  // Initial Salary & Payslips
  static List<Payslip> getPayslips(String empId) {
    final breakdown = SalaryBreakdown(
      empId: empId,
      empName: empId == 'EMP-2026-102' ? 'Alex Rivera' : 'Sarah Jenkins',
      monthYear: 'August 2026',
      basicPay: 5000.0,
      hra: 2000.0,
      specialAllowance: 1500.0,
      pfDeduction: 600.0,
      taxDeduction: 850.0,
      healthInsurance: 250.0,
    );

    return [
      Payslip(
        id: 'PS-2026-08',
        monthYear: 'August 2026',
        payDate: DateTime(2026, 8, 30),
        breakdown: breakdown,
        status: 'Paid',
      ),
      Payslip(
        id: 'PS-2026-07',
        monthYear: 'July 2026',
        payDate: DateTime(2026, 7, 30),
        breakdown: breakdown,
        status: 'Paid',
      ),
      Payslip(
        id: 'PS-2026-06',
        monthYear: 'June 2026',
        payDate: DateTime(2026, 6, 30),
        breakdown: breakdown,
        status: 'Paid',
      ),
    ];
  }

  // Recruitment
  static List<JobOpening> getJobOpenings() {
    return [
      JobOpening(
        id: 'JOB-01',
        title: 'Senior Flutter Developer',
        department: 'Engineering',
        location: 'Remote / HQ',
        openings: 2,
        experience: '4+ Years',
        postedDate: DateTime.now().subtract(const Duration(days: 14)),
      ),
      JobOpening(
        id: 'JOB-02',
        title: 'UI/UX Mobile Specialist',
        department: 'Design',
        location: 'Hybrid',
        openings: 1,
        experience: '3+ Years',
        postedDate: DateTime.now().subtract(const Duration(days: 7)),
      ),
      JobOpening(
        id: 'JOB-03',
        title: 'HR Talent Acquisition Lead',
        department: 'Human Resources',
        location: 'On-site',
        openings: 1,
        experience: '5+ Years',
        postedDate: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
  }

  static List<Candidate> getCandidates() {
    return [
      Candidate(
        id: 'CAN-801',
        jobId: 'JOB-01',
        jobTitle: 'Senior Flutter Developer',
        name: 'Jordan Lee',
        email: 'jordan.lee@dev.io',
        phone: '+1 555-0912',
        experience: '5 Years',
        stage: CandidateStage.interview,
        appliedDate: DateTime.now().subtract(const Duration(days: 10)),
        interviewDate: 'Tomorrow at 2:00 PM',
        rating: 4.8,
      ),
      Candidate(
        id: 'CAN-802',
        jobId: 'JOB-01',
        jobTitle: 'Senior Flutter Developer',
        name: 'Samantha Ray',
        email: 'samantha.r@code.com',
        phone: '+1 555-0844',
        experience: '4 Years',
        stage: CandidateStage.shortlisted,
        appliedDate: DateTime.now().subtract(const Duration(days: 8)),
        rating: 4.2,
      ),
      Candidate(
        id: 'CAN-803',
        jobId: 'JOB-02',
        jobTitle: 'UI/UX Mobile Specialist',
        name: 'Carlos Mendez',
        email: 'carlos.ux@design.org',
        phone: '+1 555-0377',
        experience: '3 Years',
        stage: CandidateStage.applied,
        appliedDate: DateTime.now().subtract(const Duration(days: 2)),
        rating: 4.0,
      ),
      Candidate(
        id: 'CAN-804',
        jobId: 'JOB-03',
        jobTitle: 'HR Talent Acquisition Lead',
        name: 'Anita Patel',
        email: 'anita.p@hrnet.com',
        phone: '+1 555-0129',
        experience: '6 Years',
        stage: CandidateStage.selected,
        appliedDate: DateTime.now().subtract(const Duration(days: 15)),
        rating: 4.9,
      ),
    ];
  }

  // Assets Management
  static List<CompanyAsset> getAssets() {
    return [
      CompanyAsset(
        id: 'AST-01',
        tagId: 'AST-2026-901',
        name: 'MacBook Pro M3 Max 16"',
        category: 'Laptop',
        serialNumber: 'C02G8711Q05D',
        status: AssetStatus.assigned,
        assignedToEmpId: 'EMP-2026-102',
        assignedToEmpName: 'Alex Rivera',
        assignedDate: DateTime(2023, 3, 16),
        condition: 'Excellent',
      ),
      CompanyAsset(
        id: 'AST-02',
        tagId: 'AST-2026-902',
        name: 'Dell UltraSharp 27" 4K Monitor',
        category: 'Monitor',
        serialNumber: 'CN-0V283H-74261',
        status: AssetStatus.assigned,
        assignedToEmpId: 'EMP-2026-102',
        assignedToEmpName: 'Alex Rivera',
        assignedDate: DateTime(2023, 3, 20),
        condition: 'Good',
      ),
      CompanyAsset(
        id: 'AST-03',
        tagId: 'AST-2026-903',
        name: 'iPhone 15 Pro Test Device',
        category: 'Mobile',
        serialNumber: 'DX3F9001PQ',
        status: AssetStatus.available,
        condition: 'New',
      ),
      CompanyAsset(
        id: 'AST-04',
        tagId: 'AST-2026-904',
        name: 'Smart Access ID Card & Badge',
        category: 'ID Card',
        serialNumber: 'RFID-88192',
        status: AssetStatus.assigned,
        assignedToEmpId: 'EMP-2026-102',
        assignedToEmpName: 'Alex Rivera',
        assignedDate: DateTime(2023, 3, 15),
        condition: 'Good',
      ),
    ];
  }

  // Attendance Records
  static List<AttendanceRecord> getAttendanceLogs() {
    return [
      AttendanceRecord(
        id: 'ATT-001',
        empId: 'EMP-2026-102',
        empName: 'Alex Rivera',
        date: DateTime.now(),
        checkIn: DateTime.now().subtract(const Duration(hours: 4, minutes: 12)),
        workingHours: 4.2,
        status: AttendanceStatus.present,
      ),
      AttendanceRecord(
        id: 'ATT-002',
        empId: 'EMP-2026-102',
        empName: 'Alex Rivera',
        date: DateTime.now().subtract(const Duration(days: 1)),
        checkIn: DateTime(2026, 8, 26, 9, 0),
        checkOut: DateTime(2026, 8, 26, 17, 30),
        workingHours: 8.5,
        status: AttendanceStatus.present,
      ),
      AttendanceRecord(
        id: 'ATT-003',
        empId: 'EMP-2026-102',
        empName: 'Alex Rivera',
        date: DateTime.now().subtract(const Duration(days: 2)),
        checkIn: DateTime(2026, 8, 25, 9, 25),
        checkOut: DateTime(2026, 8, 25, 17, 30),
        workingHours: 8.1,
        status: AttendanceStatus.late,
      ),
      AttendanceRecord(
        id: 'ATT-004',
        empId: 'EMP-2026-103',
        empName: 'Michael Chen',
        date: DateTime.now(),
        checkIn: DateTime.now().subtract(const Duration(hours: 3, minutes: 45)),
        workingHours: 3.75,
        status: AttendanceStatus.present,
      ),
    ];
  }

  // Credentials & Documents
  static List<EmployeeCredential> getCredentials(String empId) {
    return [
      EmployeeCredential(
        id: 'DOC-101',
        empId: empId,
        documentName: 'National ID / Aadhaar Card',
        documentType: 'ID Proof',
        uploadDate: DateTime(2023, 3, 15),
        fileSize: '1.8 MB',
        status: DocStatus.verified,
      ),
      EmployeeCredential(
        id: 'DOC-102',
        empId: empId,
        documentName: 'Bachelor of Computer Science Degree',
        documentType: 'Qualification',
        uploadDate: DateTime(2023, 3, 15),
        fileSize: '3.4 MB',
        status: DocStatus.verified,
      ),
      EmployeeCredential(
        id: 'DOC-103',
        empId: empId,
        documentName: 'Employment Agreement 2026',
        documentType: 'Contract',
        uploadDate: DateTime(2026, 1, 1),
        expiryDate: DateTime(2027, 12, 31),
        fileSize: '512 KB',
        status: DocStatus.verified,
      ),
      EmployeeCredential(
        id: 'DOC-104',
        empId: empId,
        documentName: 'AWS Certified Solutions Architect',
        documentType: 'Certificate',
        uploadDate: DateTime(2025, 11, 10),
        expiryDate: DateTime(2027, 11, 10),
        fileSize: '2.1 MB',
        status: DocStatus.verified,
      ),
    ];
  }

  // Performance Reviews
  static PerformanceReview getPerformanceReview(String empId) {
    return PerformanceReview(
      id: 'PRF-2026-Q2',
      empId: empId,
      empName: empId == 'EMP-2026-102' ? 'Alex Rivera' : 'Sarah Jenkins',
      reviewerName: 'Sarah Jenkins (HR Director)',
      score: 4.8,
      cycle: 'Q2 2026 Review',
      feedback:
          'Alex demonstrated exceptional leadership during the HRMS mobile release. Consistently exceeds code quality standards and mentors junior devs.',
      reviewDate: DateTime(2026, 7, 15),
      goals: [
        OKRGoal(
          id: 'G1',
          title: 'Implement Clean State Management for HRMS Mobile',
          category: 'Architecture',
          progress: 1.0,
          dueDate: DateTime(2026, 8, 30),
        ),
        OKRGoal(
          id: 'G2',
          title: 'Achieve 95% Unit Test Coverage on Core Services',
          category: 'Quality Assurance',
          progress: 0.85,
          dueDate: DateTime(2026, 9, 15),
        ),
        OKRGoal(
          id: 'G3',
          title: 'Conduct Cross-Functional Tech Sharing Session',
          category: 'Knowledge Sharing',
          progress: 0.60,
          dueDate: DateTime(2026, 9, 30),
        ),
      ],
    );
  }

  // LMS Courses & Employee Engagement
  static List<LMSCourse> getCourses() {
    return [
      LMSCourse(
        id: 'CRS-01',
        title: 'Advanced Flutter State Management & Clean Architecture',
        category: 'Mobile Engineering',
        duration: '6 hrs 30 mins',
        totalModules: 10,
        completedModules: 8,
        instructor: 'Dr. Robert Martin',
        thumbnailUrl: 'https://picsum.photos/300/180?random=1',
      ),
      LMSCourse(
        id: 'CRS-02',
        title: 'Corporate Security & Data Privacy Guidelines 2026',
        category: 'Compliance',
        duration: '2 hrs 15 mins',
        totalModules: 4,
        completedModules: 4,
        instructor: 'Compliance Team',
        thumbnailUrl: 'https://picsum.photos/300/180?random=2',
      ),
      LMSCourse(
        id: 'CRS-03',
        title: 'Agile Product Leadership & Design Thinking',
        category: 'Management',
        duration: '4 hrs 45 mins',
        totalModules: 8,
        completedModules: 3,
        instructor: 'Elena Rostova',
        thumbnailUrl: 'https://picsum.photos/300/180?random=3',
      ),
    ];
  }

  static List<Announcement> getAnnouncements() {
    return [
      Announcement(
        id: 'ANN-01',
        title: 'Annual Company Hackathon 2026 Announced!',
        content:
            'Registration is now open for TechSprint 2026! Form teams up to 4 members. Exciting prizes await.',
        author: 'HR Communications',
        date: DateTime.now().subtract(const Duration(hours: 3)),
        category: 'Event',
      ),
      Announcement(
        id: 'ANN-02',
        title: 'Q3 Town Hall Meeting & Product Roadmap Presentation',
        content:
            'Join us on Friday at 3:00 PM in Main Auditorium & Zoom for the executive update.',
        author: 'Executive Leadership',
        date: DateTime.now().subtract(const Duration(days: 1)),
        category: 'HR Update',
      ),
    ];
  }

  static List<Poll> getPolls() {
    return [
      Poll(
        id: 'POL-01',
        question:
            'Which venue preference do you have for the upcoming Annual Gala?',
        options: [
          PollOption(id: 'O1', optionText: 'Beachside Resort', votes: 42),
          PollOption(id: 'O2', optionText: 'Mountain Golf Club', votes: 28),
          PollOption(id: 'O3', optionText: 'City Grand Ballroom', votes: 15),
        ],
        expiresAt: DateTime.now().add(const Duration(days: 3)),
      ),
    ];
  }

  // Notifications
  static List<AppNotification> getNotifications() {
    return [
      AppNotification(
        id: 'NOTIF-01',
        title: 'Leave Request Approved',
        message:
            'Your leave request REQ-504 for Overtime Claim has been approved by HR.',
        timestamp: DateTime.now().subtract(const Duration(minutes: 25)),
        category: NotificationCategory.request,
      ),
      AppNotification(
        id: 'NOTIF-02',
        title: 'August 2026 Payslip Available',
        message:
            'Your monthly payslip for August 2026 has been generated and paid.',
        timestamp: DateTime.now().subtract(const Duration(hours: 2)),
        category: NotificationCategory.salary,
        isRead: true,
      ),
      AppNotification(
        id: 'NOTIF-03',
        title: 'New Company Announcement',
        message: 'HR published: Annual Company Hackathon 2026 Announced!',
        timestamp: DateTime.now().subtract(const Duration(hours: 3)),
        category: NotificationCategory.announcement,
      ),
    ];
  }
}
