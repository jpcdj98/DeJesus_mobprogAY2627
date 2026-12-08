import 'package:flutter_test/flutter_test.dart';
import 'package:dejesus_mobprog/data/newsfeed_data.dart';

void main() {
  test('provides ten posts and twenty post-context notifications', () {
    expect(newsFeedPosts, hasLength(10));
    expect(newsFeedNotifications, hasLength(20));
    expect(
      newsFeedNotifications,
      everyElement(
        predicate<PostNotification>(
          (notification) => newsFeedPosts.any(
            (post) =>
                post.userName == notification.name &&
                post.content == notification.post,
          ),
        ),
      ),
    );
    expect(
      newsFeedNotifications.every(
        (notification) => notification.name != 'Test',
      ),
      isTrue,
    );
  });

  test('posts can choose their own optional asset image', () {
    final postsWithImages = newsFeedPosts
        .where((post) => post.imageAsset != null)
        .toList();

    expect(postsWithImages, hasLength(2));
    expect(
      postsWithImages.map((post) => post.imageAsset),
      containsAll([
        'assets/images/uncle dags.jpg',
        'assets/images/shanti dope.jpg',
      ]),
    );
  });
}
