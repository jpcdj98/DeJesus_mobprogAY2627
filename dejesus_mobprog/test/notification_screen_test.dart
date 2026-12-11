import 'package:dejesus_mobprog/screens/notification_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('notification opens its associated post', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, child) =>
            const MaterialApp(home: Scaffold(body: NotificationScreen())),
      ),
    );

    await tester.tap(find.text('liked your post').first);
    await tester.pumpAndSettle();

    expect(find.text('batibot'), findsOneWidget);
    expect(find.text('October 11'), findsOneWidget);
    expect(find.text('100'), findsOneWidget);
  });
}
