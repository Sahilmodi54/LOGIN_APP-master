import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_application_2/main.dart';

void main() {
  testWidgets('Login UI Test', (WidgetTester tester) async {
    // 👉 App load करो
    await tester.pumpWidget(const MaterialApp(home: LoginPage()));

    // 👉 Email & Password fields check
    expect(find.byType(TextField), findsNWidgets(2));

    // 👉 Login button check
    expect(find.text('Login'), findsOneWidget);

    // 👉 AppBar title check
    expect(find.text('Login UI'), findsOneWidget);

    // 👉 Developer name check
    expect(find.text('DEVELOPED BY BHUPENDRA SINH'), findsOneWidget);
  });
}
