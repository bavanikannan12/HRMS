import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hrms_mobile/main.dart';
import 'package:hrms_mobile/models/user.dart';
import 'package:hrms_mobile/providers/auth_provider.dart';
import 'package:hrms_mobile/providers/theme_provider.dart';

void main() {
  testWidgets('HRMS App loads smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const HrmsApp());
    expect(find.byType(HrmsApp), findsOneWidget);
  });

  test('valid HR credentials create an HR session', () async {
    final auth = AuthProvider();

    final result = await auth.login(
      usernameOrEmail: 'hr.admin@company.com',
      password: 'password123',
      role: UserRole.hr,
    );

    expect(result, isTrue);
    expect(auth.currentUser?.role, UserRole.hr);
  });

  test('employee credentials cannot create an HR session', () async {
    final auth = AuthProvider();

    final result = await auth.login(
      usernameOrEmail: 'alex.rivera@company.com',
      password: 'password123',
      role: UserRole.hr,
    );

    expect(result, isFalse);
    expect(auth.currentUser, isNull);
    expect(auth.errorMessage, isNotNull);
  });

  test(
    'employee ID creates an employee session and logout clears it',
    () async {
      final auth = AuthProvider();

      final result = await auth.login(
        usernameOrEmail: 'EMP-2026-102',
        password: 'password123',
        role: UserRole.employee,
      );

      expect(result, isTrue);
      expect(auth.currentUser?.role, UserRole.employee);

      auth.logout();

      expect(auth.isAuthenticated, isFalse);
      expect(auth.currentUser, isNull);
    },
  );

  test('light mode is the default and can be changed manually', () {
    final theme = ThemeProvider();

    expect(theme.themeMode, ThemeMode.light);

    theme.toggleTheme();
    expect(theme.themeMode, ThemeMode.dark);

    theme.toggleTheme();
    expect(theme.themeMode, ThemeMode.light);
  });
}
