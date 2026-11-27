import 'package:flutter_test/flutter_test.dart';
import 'package:eduvera/main.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('Eduvera dashboard smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const EduveraApp());

    expect(find.text('Eduvera Academy'), findsOneWidget);
    expect(find.text('Featured Courses'), findsOneWidget);
  });

  testWidgets('Search functionality filters courses', (WidgetTester tester) async {
    await tester.pumpWidget(const EduveraApp());

    expect(find.text('Flutter Masterclass 2026: Mobile Development'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Python');
    await tester.pump();

    expect(find.text('Python for Data Science & Machine Learning'), findsOneWidget);
    expect(find.text('Flutter Masterclass 2026: Mobile Development'), findsNothing);
  });

  testWidgets('Category filter updates displayed courses', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const EduveraApp());

    await tester.tap(find.widgetWithText(ChoiceChip, 'UI/UX Design'));
    await tester.pumpAndSettle();

    expect(find.text('Advanced UI/UX Design Systems & Figma'), findsOneWidget);
    expect(find.text('Flutter Masterclass 2026: Mobile Development'), findsNothing);
  });

  testWidgets('Favorite toggle changes favorite icon state', (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 1400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(const EduveraApp());

    final favoriteIcons = find.byIcon(Icons.favorite_border);
    expect(favoriteIcons, findsWidgets);

    await tester.tap(favoriteIcons.first);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsWidgets);
  });

  testWidgets('Empty state shown when search yields no results', (WidgetTester tester) async {
    await tester.pumpWidget(const EduveraApp());

    await tester.enterText(find.byType(TextField), 'NonExistentCourseXYZ');
    await tester.pump();

    expect(find.text('No courses found'), findsOneWidget);
  });
}
