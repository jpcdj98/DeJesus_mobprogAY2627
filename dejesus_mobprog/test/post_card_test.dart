import 'package:dejesus_mobprog/widgets/post_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('omits the image placeholder when a post has no image', (
    tester,
  ) async {
    await _pumpPostCard(tester);

    expect(find.byIcon(Icons.image_not_supported_outlined), findsNothing);
  });

  testWidgets('omits the image placeholder for an empty image value', (
    tester,
  ) async {
    await _pumpPostCard(tester, imageAsset: '  ');

    expect(find.byIcon(Icons.image_not_supported_outlined), findsNothing);
  });

  testWidgets('toggles the like count in the feed', (tester) async {
    await _pumpPostCard(tester);

    await tester.tap(find.byIcon(Icons.thumb_up_outlined));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up), findsOneWidget);

    await tester.tap(find.byIcon(Icons.thumb_up));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up_outlined), findsOneWidget);
  });

  testWidgets('syncs detail screen like toggles back to the feed', (
    tester,
  ) async {
    await _pumpPostCard(tester);

    await tester.tap(find.byIcon(Icons.thumb_up_outlined));
    await tester.pump();
    await tester.tap(find.text('Post content'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('1'));
    await tester.pump();

    expect(find.text('Like'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('0'), findsOneWidget);
    expect(find.byIcon(Icons.thumb_up_outlined), findsOneWidget);
  });
}

Future<void> _pumpPostCard(WidgetTester tester, {String? imageAsset}) async {
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(412, 715),
      builder: (_, child) => MaterialApp(
        home: PostCard(
          userName: 'Test',
          postContent: 'Post content',
          date: 'Today',
          imageAsset: imageAsset,
        ),
      ),
    ),
  );
}
