import 'package:flutter_test/flutter_test.dart';
import 'package:dejesus_mobprog/data/newsfeed_data.dart';

void main() {
  test('provides eleven posts and twenty-two post-context notifications', () {
    expect(newsFeedPosts, hasLength(11));
    expect(newsFeedNotifications, hasLength(22));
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

    expect(postsWithImages, hasLength(4));
    expect(
      postsWithImages.map((post) => post.imageAsset),
      containsAll([
        'assets/images/re350.jpeg',
        'assets/images/clc450.jpeg',
        'assets/images/uncle dags.jpg',
        'assets/images/shanti dope.jpg',
      ]),
    );
  });

  test('notifications inherit their post image source', () {
    final notificationsWithImages = newsFeedNotifications
        .where((notification) => notification.imageAsset != null)
        .toList();

    expect(notificationsWithImages, hasLength(8));
    expect(
      notificationsWithImages.map((notification) => notification.imageAsset),
      containsAll([
        'assets/images/re350.jpeg',
        'assets/images/re350.jpeg',
        'assets/images/clc450.jpeg',
        'assets/images/clc450.jpeg',
        'assets/images/uncle dags.jpg',
        'assets/images/uncle dags.jpg',
        'assets/images/shanti dope.jpg',
        'assets/images/shanti dope.jpg',
      ]),
    );
  });
}
