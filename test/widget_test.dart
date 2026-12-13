import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_cv/main.dart';

void main() {
  Future<void> pumpAtSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const CvApp());
  }

  testWidgets('CV renders on a narrow phone screen', (tester) async {
    await pumpAtSize(tester, const Size(400, 900));

    expect(find.text('OEB MENGLY'), findsOneWidget);
    expect(find.text('SUMMARY'), findsOneWidget);
    expect(find.text('WORK EXPERIENCE'), findsOneWidget);
    expect(find.text('PROJECTS'), findsOneWidget);
    expect(find.text('REFERENCES'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('CV renders the two-column desktop layout', (tester) async {
    await pumpAtSize(tester, const Size(1280, 900));

    expect(find.text('OEB MENGLY'), findsOneWidget);
    expect(find.text('CONTACT'), findsOneWidget);
    expect(find.text('SKILLS'), findsOneWidget);
    expect(find.text('WORK EXPERIENCE'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Phone, email and GitHub links are tappable', (tester) async {
    await pumpAtSize(tester, const Size(1280, 900));

    // Github row in the sidebar.
    final githubRow = find.ancestor(
      of: find.byIcon(Icons.code_rounded),
      matching: find.byType(InkWell),
    );
    expect(githubRow, findsOneWidget);

    // Email row (sidebar + reference section).
    final emailRows = find.ancestor(
      of: find.byIcon(Icons.email_rounded),
      matching: find.byType(InkWell),
    );
    expect(emailRows, findsNWidgets(2));

    // Phone row (sidebar + reference section).
    final phoneRows = find.ancestor(
      of: find.byIcon(Icons.phone_rounded),
      matching: find.byType(InkWell),
    );
    expect(phoneRows, findsNWidgets(2));
  });
}
