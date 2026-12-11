import '../constants.dart';

import 'package:material_ui/material_ui.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../widgets/custom_image.dart';
import '../widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    this.numOfLikes = 0,
    required this.date,
    this.imageUrl = '',
    this.profileImageUrl = '',
    this.isLiked = false,
    this.onLikeChanged,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String imageUrl;
  final String profileImageUrl;
  final bool isLiked;
  final void Function(int numOfLikes, bool isLiked)? onLikeChanged;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _numOfLikes;
  late bool _isLiked;

  @override
  void initState() {
    super.initState();
    _numOfLikes = widget.numOfLikes;
    _isLiked = widget.isLiked;
  }

  @override
  Widget build(BuildContext context) {
    final screen = widget;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: screen.userName,
          fontSize: ScreenUtil().setSp(20),
          color: Colors.black,
        ),
      ),
      body: Container(
        color: Colors.white,
        height: ScreenUtil().screenHeight,
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (screen.imageUrl.isNotEmpty)
                CustomImage(
                  source: screen.imageUrl,
                  width: double.infinity,
                  height: ScreenUtil().setHeight(250),
                  fit: BoxFit.contain,
                ),
              SizedBox(height: ScreenUtil().setHeight(20)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(
                      radius: ScreenUtil().setSp(20),
                      child: ClipOval(
                        child: CustomImage(
                          source: screen.profileImageUrl,
                          width: ScreenUtil().setSp(40),
                          height: ScreenUtil().setSp(40),
                          fallbackIcon: Icons.person,
                        ),
                      ),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomText(
                            text: screen.userName,
                            fontSize: ScreenUtil().setSp(25),
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              CustomText(
                                text: screen.date,
                                fontSize: ScreenUtil().setSp(15),
                                color: Colors.grey,
                              ),
                              SizedBox(width: ScreenUtil().setWidth(5)),
                              Icon(
                                Icons.public,
                                color: Colors.grey,
                                size: ScreenUtil().setSp(15),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: ScreenUtil().setWidth(10)),
                    const Icon(Icons.more_horiz),
                  ],
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(15)),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                alignment: Alignment.centerLeft,
                child: CustomText(
                  text: screen.postContent,
                  fontSize: ScreenUtil().setSp(18),
                  color: Colors.black,
                ),
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              Divider(),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: ScreenUtil().setWidth(20),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton.icon(
                      onPressed: () {
                        final isLiked = !_isLiked;
                        setState(() {
                          _isLiked = isLiked;
                          _numOfLikes += isLiked ? 1 : -1;
                        });
                        screen.onLikeChanged?.call(_numOfLikes, _isLiked);
                      },
                      icon: Icon(
                        _isLiked ? Icons.thumb_up : Icons.thumb_up_outlined,
                        color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                      ),
                      label: CustomText(
                        text: (_numOfLikes == 0)
                            ? 'Like'
                            : _numOfLikes.toString(),
                        fontSize: ScreenUtil().setSp(12),
                        color: _isLiked ? FB_PRIMARY : FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.comment, color: FB_DARK_PRIMARY),
                      label: CustomText(
                        text: 'Comment',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () {},
                      icon: const Icon(Icons.redo, color: FB_DARK_PRIMARY),
                      label: CustomText(
                        text: 'Share',
                        fontSize: ScreenUtil().setSp(12),
                        color: FB_DARK_PRIMARY,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
