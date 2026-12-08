import 'package:material_ui/material_ui.dart';

import '../data/newsfeed_data.dart';
import '../widgets/post_card.dart';

class NewsFeedScreen extends StatelessWidget {
  const NewsFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: newsFeedPosts.length,
      itemBuilder: (context, index) {
        final post = newsFeedPosts[index];
        return PostCard(
          userName: post.userName,
          postContent: post.content,
          numOfLikes: post.likes,
          imageAsset: post.imageAsset,
          date: post.date,
        );
      },
    );
  }
}
