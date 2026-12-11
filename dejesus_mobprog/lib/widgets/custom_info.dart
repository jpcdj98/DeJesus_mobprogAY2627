import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screens/detail_screen.dart';
import 'custom_text.dart';
import 'custom_image.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.icon = const Icon(Icons.person),
    this.profileImageUrl = '',
    this.atProfile = false,
    this.date = '',
    this.imageUrl = '',
    this.numOfLikes = 0,
    this.imageAsset,
  });

  final String name;
  final String post;
  final String description;
  final Icon icon;
  final String profileImageUrl;
  final bool atProfile;
  final String date;
  final String imageUrl;
  final int numOfLikes;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    final imageSource = profileImageUrl.isNotEmpty
        ? profileImageUrl
        : imageAsset;

    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: InkWell(
        onTap: () {
          if (atProfile) return;
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailScreen(
                userName: name,
                postContent: post,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: imageUrl.isNotEmpty ? imageUrl : imageAsset ?? '',
                profileImageUrl: profileImageUrl,
              ),
            ),
          );
        },
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (imageSource != null && imageSource.isNotEmpty)
              ClipOval(
                child: CustomImage(
                  source: imageSource,
                  width: ScreenUtil().setSp(42),
                  height: ScreenUtil().setSp(42),
                  fallbackIcon: Icons.person,
                ),
              )
            else
              icon,
            SizedBox(width: ScreenUtil().setWidth(14)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    text: name,
                    fontSize: ScreenUtil().setSp(15),
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                  CustomText(
                    text: 'Posted: $post',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                  ),
                  CustomText(
                    text: description,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.black,
                    fontStyle: FontStyle.italic,
                  ),
                  SizedBox(height: ScreenUtil().setHeight(5)),
                  CustomText(
                    text: date,
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey.shade400,
                  ),
                ],
              ),
            ),
            SizedBox(width: ScreenUtil().setWidth(8)),
            const Icon(Icons.more_horiz),
          ],
        ),
      ),
    );
  }
}
