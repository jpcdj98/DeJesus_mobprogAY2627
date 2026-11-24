import 'package:flutter/material.dart';

import '../widgets/newsfeed_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const posts = [
      _NewsFeedPost(
        userName: 'John Paul De Jesus',
        content: 'batibot',
        likes: 100,
        date: 'October 11',
      ),
      _NewsFeedPost(
        userName: 'Uncle Dags',
        content: 'Kicking off the holiday season with esmiringhoi!',
        likes: 200,
        hasImage: true,
        date: 'December 2',
      ),
      _NewsFeedPost(
        userName: 'Shanti Dope',
        content: 'SMmiringhoi.',
        likes: 96,
        date: 'December 16',
      ),
      _NewsFeedPost(
        userName: 'Al James',
        content: 'Miringhoi.',
        likes: 69,
        date: 'December 17',
      ),
      _NewsFeedPost(
        userName: 'Smugglaz',
        content: 'hoi.',
        likes: 67,
        date: 'December 18',
      ),
      _NewsFeedPost(
        userName: 'Flow G',
        content: 'Miring.',
        likes: 69,
        date: 'December 19',
      ),
      _NewsFeedPost(
        userName: 'Glock 9',
        content: 'SM.',
        likes: 420,
        date: 'December 20',
      ),
      _NewsFeedPost(
        userName: '6ix9ine',
        content: 'Miringhoi.',
        likes: 67,
        date: 'December 21',
      ),
      _NewsFeedPost(
        userName: 'Because',
        content: 'Esmiring.',
        likes: 420,
        date: 'December 22',
      ),
      _NewsFeedPost(
        userName: 'Bugoy na koykoy',
        content: 'Esmiringhey.',
        likes: 69,
        date: 'December 23',
      ),
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsFeedCard(
          userName: post.userName,
          postContent: post.content,
          numOfLikes: post.likes,
          hasImage: post.hasImage,
          date: post.date,
        );
      },
    );
  }
}

class _NewsFeedPost {
  const _NewsFeedPost({
    required this.userName,
    required this.content,
    required this.likes,
    required this.date,
    this.hasImage = false,
  });

  final String userName;
  final String content;
  final int likes;
  final String date;
  final bool hasImage;
}
