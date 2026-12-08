import 'package:dejesus_mobprog/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('AppBar title follows the selected page', (tester) async {
    await tester.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(412, 715),
        builder: (_, child) => const MaterialApp(home: HomeScreen()),
      ),
    );

    expect(_findAppBarTitle('FriendLoop'), findsOneWidget);

    await tester.tap(_findBottomNavIcon(Icons.notifications));
    await tester.pumpAndSettle();

    expect(_findAppBarTitle('Notifications'), findsOneWidget);

    await tester.tap(_findBottomNavIcon(Icons.person));
    await tester.pumpAndSettle();

    expect(_findAppBarTitle('Profile'), findsOneWidget);

    await tester.tap(_findBottomNavIcon(Icons.home));
    await tester.pumpAndSettle();

    expect(_findAppBarTitle('FriendLoop'), findsOneWidget);
  });
}

Finder _findAppBarTitle(String title) =>
    find.descendant(of: find.byType(AppBar), matching: find.text(title));

Finder _findBottomNavIcon(IconData icon) => find.descendant(
  of: find.byType(BottomNavigationBar),
  matching: find.byIcon(icon),
);
