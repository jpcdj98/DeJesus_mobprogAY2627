class NewsFeedPost {
  const NewsFeedPost({
    required this.userName,
    required this.content,
    required this.likes,
    required this.date,
    this.imageAsset,
  });

  final String userName;
  final String content;
  final int likes;
  final String date;
  final String? imageAsset;
}

class PostNotification {
  const PostNotification({
    required this.name,
    required this.post,
    required this.description,
    required this.date,
    required this.numOfLikes,
    this.imageAsset,
  });

  final String name;
  final String post;
  final String description;
  final String date;
  final int numOfLikes;
  final String? imageAsset;
}

const newsFeedPosts = <NewsFeedPost>[
  NewsFeedPost(
    userName: 'John Paul De Jesus',
    content: 'batibot',
    likes: 100,
    date: 'October 11',
    imageAsset: 'assets/images/re350.jpeg',
  ),
  NewsFeedPost(
    userName: 'John Paul De Jesus',
    content: 'cl450',
    likes: 0,
    date: 'October 12',
    imageAsset: 'assets/images/clc450.jpeg',
  ),
  NewsFeedPost(
    userName: 'Uncle Dags',
    content: 'Kicking off the holiday season with esmiringhoi!',
    likes: 200,
    date: 'December 2',
    imageAsset: 'assets/images/uncle dags.jpg',
  ),
  NewsFeedPost(
    userName: 'Shanti Dope',
    content: 'SMmiringhoi.',
    likes: 96,
    date: 'December 16',
    imageAsset: 'assets/images/shanti dope.jpg',
  ),
  NewsFeedPost(
    userName: 'Al James',
    content: 'Miringhoi.',
    likes: 69,
    date: 'December 17',
  ),
  NewsFeedPost(
    userName: 'Smugglaz',
    content: 'hoi.',
    likes: 67,
    date: 'December 18',
  ),
  NewsFeedPost(
    userName: 'Flow G',
    content: 'Miring.',
    likes: 69,
    date: 'December 19',
  ),
  NewsFeedPost(
    userName: 'Glock 9',
    content: 'SM.',
    likes: 420,
    date: 'December 20',
  ),
  NewsFeedPost(
    userName: '6ix9ine',
    content: 'Miringhoi.',
    likes: 67,
    date: 'December 21',
  ),
  NewsFeedPost(
    userName: 'Because',
    content: 'Esmiring.',
    likes: 420,
    date: 'December 22',
  ),
  NewsFeedPost(
    userName: 'Bugoy na koykoy',
    content: 'Esmiringhey.',
    likes: 69,
    date: 'December 23',
  ),
];

final newsFeedNotifications = List<PostNotification>.unmodifiable(
  newsFeedPosts.expand(
    (post) => [
      PostNotification(
        name: post.userName,
        post: post.content,
        description: 'liked your post',
        date: post.date,
        numOfLikes: post.likes,
        imageAsset: post.imageAsset,
      ),
      PostNotification(
        name: post.userName,
        post: post.content,
        description: 'commented on your post',
        date: post.date,
        numOfLikes: post.likes,
        imageAsset: post.imageAsset,
      ),
    ],
  ),
);
