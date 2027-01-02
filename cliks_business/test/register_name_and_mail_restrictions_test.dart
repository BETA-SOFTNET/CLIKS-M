import 'dart:convert';

import 'package:clicks_business_frontend/core/network/api_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:clicks_business_frontend/features/auth/pages/register_account_type_screen.dart';
import 'package:clicks_business_frontend/l10n/app_localizations.dart';

void main() {
  setUp(() {
    ApiClient.setHttpClient(
      MockClient((_) async {
        return http.Response(
          jsonEncode({
            'success': true,
            'available': true,
            'suggestions': <String>[],
            'data': <String, dynamic>{'available': true},
          }),
          200,
        );
      }),
    );
  });

  tearDown(() {
    ApiClient.setHttpClient(null);
  });

  group('RegisterAccountTypeScreen Name & Mail Creation Restrictions', () {
    Widget buildTestWidget() {
      return const ProviderScope(
        child: MaterialApp(
          locale: Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: RegisterAccountTypeScreen(initialStep: 'personal'),
          ),
        ),
      );
    }

    testWidgets('First Name and Last Name must be between 2 and 30 characters', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      // Navigate to personal profile step
      final forMyselfCard = find.text('For myself');
      if (forMyselfCard.evaluate().isNotEmpty) {
        await tester.tap(forMyselfCard);
        await tester.pumpAndSettle();
      }

      // Verify Personal Details step is visible
      expect(find.text('Personal Details'), findsOneWidget);

      final nextStepBtn = find.text('Next Step');
      final textFields = find.byType(TextField);
      expect(textFields, findsWidgets);

      // 1. Empty submission
      await tester.tap(nextStepBtn);
      await tester.pumpAndSettle();

      expect(find.text('First Name is required'), findsOneWidget);
      expect(find.text('Last Name is required'), findsOneWidget);

      // 2. Too short (< 2 chars)
      await tester.enterText(textFields.at(0), 'A'); // 1 char
      await tester.pumpAndSettle();

      await tester.tap(nextStepBtn);
      await tester.pumpAndSettle();

      expect(find.text('First Name must be at least 2 characters'), findsOneWidget);

      // 3. Valid name between 2 and 30 chars
      await tester.enterText(textFields.at(0), 'Alexander'); // 9 chars
      await tester.pumpAndSettle();

      // Last name too short (< 2 chars)
      final lastNameField = textFields.at(1);
      await tester.enterText(lastNameField, 'L'); // 1 char
      await tester.pumpAndSettle();

      await tester.tap(nextStepBtn);
      await tester.pumpAndSettle();

      expect(find.text('First Name must be at least 2 characters'), findsNothing);
      expect(find.text('Last Name must be at least 2 characters'), findsOneWidget);

      // Enter valid last name (6 to 15 chars)
      await tester.enterText(lastNameField, 'Franklin'); // 8 chars
      await tester.pumpAndSettle();

      // Valid DOB
      final dobField = textFields.at(2);
      await tester.enterText(dobField, '15/08/1995');
      await tester.pumpAndSettle();

      // Tap Next Step -> should proceed to choose email address
      await tester.tap(nextStepBtn);
      await tester.pumpAndSettle();

      expect(find.text('Choose your email address'), findsOneWidget);
    });

    testWidgets('Mail creation custom handle requires at least 7 letters and 3 numbers', (tester) async {
      tester.view.physicalSize = const Size(1280, 800);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(buildTestWidget());
      await tester.pumpAndSettle();

      // Step 1: selection
      final forMyselfCard = find.text('For myself');
      if (forMyselfCard.evaluate().isNotEmpty) {
        await tester.tap(forMyselfCard);
        await tester.pumpAndSettle();
      }

      // Step 2: enter valid names & DOB
      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(0), 'Alexander');
      await tester.enterText(textFields.at(1), 'Hamilton');
      await tester.enterText(textFields.at(2), '11/01/1990');
      await tester.pumpAndSettle();

      await tester.tap(find.text('Next Step'));
      await tester.pumpAndSettle();

      expect(find.text('Choose your email address'), findsOneWidget);

      // Custom handle field
      final usernameField = find.byType(TextField).first;

      // 1. Test empty handle
      await tester.enterText(usernameField, '');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next Step'));
      await tester.pumpAndSettle();
      expect(find.text('Username is required'), findsOneWidget);

      // 2. Test handle with fewer than 7 letters and 3 numbers
      await tester.enterText(usernameField, 'alex');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next Step'));
      await tester.pumpAndSettle();
      expect(
        find.text('Must contain at least 7 letters and 3 numbers (e.g. rahulkm123)'),
        findsOneWidget,
      );

      // 3. Test handle with invalid/insufficient digits (e.g. alexander99 has only 2 digits)
      await tester.enterText(usernameField, 'alexander99');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next Step'));
      await tester.pumpAndSettle();
      expect(
        find.text('Must contain at least 7 letters and 3 numbers (e.g. rahulkm123)'),
        findsOneWidget,
      );

      // 4. Test valid handle with >= 7 letters and >= 3 numbers
      await tester.enterText(usernameField, 'alexander999'); // 9 letters, 3 digits
      await tester.pumpAndSettle();
      await tester.tap(find.text('Next Step'));
      await tester.pumpAndSettle();

      // Should advance past mail step to Mobile Verification
      expect(find.text('Mobile Verification'), findsOneWidget);
    });
  });
}
