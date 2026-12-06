import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sokhannegar/main.dart';

void main() {
  testWidgets('صفحه‌ی خانه نمایش داده می‌شود', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: SokhanNegarApp()));
    await tester.pumpAndSettle();
    expect(find.text('پروژه‌ی جدید'), findsOneWidget);
    expect(find.text('هنوز پروژه‌ای نداری'), findsOneWidget);
  });
}
