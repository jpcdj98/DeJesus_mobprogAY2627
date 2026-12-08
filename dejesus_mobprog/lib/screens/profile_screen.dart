import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

import '../constants.dart';
import '../widgets/custom_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: ScreenUtil().setSp(55),
            backgroundImage: const AssetImage('assets/images/owl.jpg'),
          ),
          SizedBox(height: ScreenUtil().setHeight(16)),
          CustomText(
            text: 'John Paul De Jesus',
            fontSize: ScreenUtil().setSp(22),
            color: FB_DARK_PRIMARY,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
