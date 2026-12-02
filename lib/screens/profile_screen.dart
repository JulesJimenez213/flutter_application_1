import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surname_mobprog/constants.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(24)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: ScreenUtil().setSp(48),
              backgroundColor: linkUpLight,
              child: Icon(
                Icons.person,
                size: ScreenUtil().setSp(52),
                color: linkUpPrimary,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(12)),
            Text(
              'Jules Jimenez',
              style: TextStyle(
                fontSize: ScreenUtil().setSp(20),
                fontWeight: FontWeight.bold,
                color: linkUpSecondary,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(6)),
            Text(
              '@juleslinkup',
              style: TextStyle(
                fontSize: ScreenUtil().setSp(13),
                color: Colors.grey,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(20)),
            FilledButton.icon(
              onPressed: () {},
              style: FilledButton.styleFrom(backgroundColor: linkUpPrimary),
              icon: const Icon(Icons.edit),
              label: const Text('Edit profile'),
            ),
          ],
        ),
      ),
    );
  }
}
