import 'package:dejesus_mobprog/widgets/custom_image.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('uses an asset provider for a non-empty local source', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CustomImage(
          source: 'assets/images/owl.jpg',
          width: 100,
          height: 100,
        ),
      ),
    );

    expect(tester.widget<Image>(find.byType(Image)).image, isA<AssetImage>());
  });

  testWidgets('uses a network provider for an HTTP source', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CustomImage(
          source: 'https://example.com/image.jpg',
          width: 100,
          height: 100,
        ),
      ),
    );

    expect(tester.widget<Image>(find.byType(Image)).image, isA<NetworkImage>());
  });

  testWidgets('shows a placeholder for an empty source', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: CustomImage(source: '  ', width: 100, height: 100),
      ),
    );

    expect(find.byType(Image), findsNothing);
    expect(find.byIcon(Icons.image_not_supported_outlined), findsOneWidget);
  });
}
