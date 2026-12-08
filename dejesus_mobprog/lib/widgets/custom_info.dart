import '../widgets/custom_text.dart';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'custom_image.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageAsset,
  });

  final String name;
  final String post;
  final String description;
  final String? imageAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(ScreenUtil().setSp(15)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipOval(
            child: CustomImage(
              source: imageAsset,
              width: ScreenUtil().setSp(42),
              height: ScreenUtil().setSp(42),
              fallbackIcon: Icons.person,
            ),
          ),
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
                  text: description,
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                ),
                CustomText(
                  text: '"$post"',
                  fontSize: ScreenUtil().setSp(12),
                  color: Colors.black,
                  fontStyle: FontStyle.italic,
                ),
              ],
            ),
          ),
          SizedBox(width: ScreenUtil().setWidth(8)),
          const Icon(Icons.more_horiz),
        ],
      ),
    );
  }
}
