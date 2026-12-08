import '../widgets/custom_info.dart' as custom_info;

import 'package:material_ui/material_ui.dart';

import '../data/newsfeed_data.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: newsFeedNotifications.length,
      itemBuilder: (context, index) {
        final notification = newsFeedNotifications[index];
        return custom_info.CustomInfo(
          name: notification.name,
          post: notification.post,
          description: notification.description,
          imageAsset: notification.imageAsset,
        );
      },
      separatorBuilder: (context, index) => const Divider(height: 1),
    );
  }
}
