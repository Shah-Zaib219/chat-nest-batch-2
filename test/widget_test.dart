import 'package:chat_nest/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';

void main() {
  tearDown(Get.reset);

  Future<void> openApp(WidgetTester tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(const ChatNest());
    await tester.pumpAndSettle();
  }

  Finder field(String hint) => find.widgetWithText(TextFormField, hint);

  testWidgets('App opens on Login with email and password fields', (
    tester,
  ) async {
    await openApp(tester);
    expect(find.text('Welcome back'), findsOneWidget);

    await tester.enterText(field('Email address'), 'student@test.com');
    await tester.enterText(field('Password'), '12345678');
    await tester.tap(find.text('Log In'));
    await tester.pumpAndSettle();
    expect(find.text('student@test.com'), findsOneWidget);
  });

  testWidgets('Eye icon shows and hides the password', (tester) async {
    await openApp(tester);
    bool hidden() => tester
        .widget<EditableText>(find.byType(EditableText).last)
        .obscureText;

    expect(hidden(), isTrue);
    await tester.tap(find.byTooltip('Show password'));
    await tester.pumpAndSettle();
    expect(hidden(), isFalse);
  });

  testWidgets('Signup opens from Login and goes back', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    expect(find.text('Create account'), findsOneWidget);

    expect(find.byType(TextFormField), findsNWidgets(4));

    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();
    expect(find.text('Welcome back'), findsOneWidget);
  });
}
