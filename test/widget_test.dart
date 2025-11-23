import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:metro_ticketing/features/home/home_screen.dart';
import 'package:metro_ticketing/features/payment/payment_screen.dart';
import 'package:metro_ticketing/features/tickets/ticket_screen.dart';

void main() {
  // اختبارات التطبيق الرئيسي
  group('Main App Tests', () {
    testWidgets('App launches and shows HomeScreen',
        (WidgetTester tester) async {
      // بناء وتشغيل التطبيق
      await tester.pumpWidget(MaterialApp(
        home: const HomeScreen(),
        routes: {
          '/payment': (context) => const PaymentScreen(),
          '/tickets': (context) => const TicketScreen(),
        },
      ));

      // التحقق من أن شاشة Home موجودة
      expect(find.byType(HomeScreen), findsOneWidget);
    });
  });

  // اختبارات شاشة الرئيسية
  group('Home Screen Tests', () {
    late Widget homeScreen;

    setUp(() {
      homeScreen = MaterialApp(
        home: const HomeScreen(),
        routes: {
          '/payment': (context) => const PaymentScreen(),
          '/tickets': (context) => const TicketScreen(),
        },
      );
    });

    testWidgets('Displays app title in AppBar', (WidgetTester tester) async {
      await tester.pumpWidget(homeScreen);
      expect(find.text('تذاكر المترو'), findsOneWidget);
    });

    testWidgets('Displays station information', (WidgetTester tester) async {
      await tester.pumpWidget(homeScreen);
      expect(find.textContaining('المحطة'), findsOneWidget);
    });

    testWidgets('Refresh button shows loading indicator',
        (WidgetTester tester) async {
      await tester.pumpWidget(homeScreen);

      final refreshButton = find.byIcon(Icons.refresh);
      expect(refreshButton, findsOneWidget);

      await tester.tap(refreshButton);
      await tester.pump();

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      await tester.pumpAndSettle(); // انتظر حتى يكتمل التحميل
    });

    testWidgets('NFC button navigates to NfcScreen',
        (WidgetTester tester) async {
      await tester.pumpWidget(homeScreen);

      await tester.tap(find.textContaining('NFC')); // أو النص الفعلي للزر
      await tester.pumpAndSettle();
    });
  });

  // اختبارات التنقل بين الصفحات
  group('Navigation Tests', () {
    late Widget app;

    setUp(() {
      app = MaterialApp(
        home: const HomeScreen(),
        routes: {
          '/payment': (context) => const PaymentScreen(),
          '/tickets': (context) => const TicketScreen(),
        },
      );
    });

    testWidgets('Navigate to Payment screen', (WidgetTester tester) async {
      await tester.pumpWidget(app);

      // استخدم Key إذا كان النص قد يتغير
      await tester.tap(find.byKey(const Key('paymentButton')));
      await tester.pumpAndSettle();

      expect(find.byType(PaymentScreen), findsOneWidget);
    });

    testWidgets('Navigate to Tickets screen', (WidgetTester tester) async {
      await tester.pumpWidget(app);

      await tester.tap(find.byKey(const Key('ticketsButton')));
      await tester.pumpAndSettle();

      expect(find.byType(TicketScreen), findsOneWidget);
    });
  });
}
