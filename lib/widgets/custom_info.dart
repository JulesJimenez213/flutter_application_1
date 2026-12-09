import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/widgets/custom_image.dart';

class CustomInfo extends StatelessWidget {
  const CustomInfo({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.avatarAsset,
    this.avatarImage,
    this.icon = const Icon(Icons.person),
  });

  final String name;
  final String post;
  final String description;
  final String? avatarAsset;
  final String? avatarImage;
  final Icon icon;

  @override
  Widget build(BuildContext context) {
    final avatarSize = ScreenUtil().setSp(42);

    return Card(
      margin: EdgeInsets.symmetric(
        horizontal: ScreenUtil().setWidth(10),
        vertical: ScreenUtil().setHeight(5),
      ),
      child: Padding(
        padding: EdgeInsets.all(ScreenUtil().setSp(10)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: avatarSize / 2,
              backgroundColor: linkUpLight,
              child:
                  (avatarImage?.trim().isNotEmpty ?? false) ||
                      (avatarAsset?.trim().isNotEmpty ?? false)
                  ? ClipOval(
                      child: SizedBox(
                        width: avatarSize,
                        height: avatarSize,
                        child: CustomImage(
                          assetPath: avatarAsset,
                          imageUrl: avatarImage,
                          placeholder: icon,
                        ),
                      ),
                    )
                  : icon,
            ),
            SizedBox(width: ScreenUtil().setWidth(10)),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(13),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  Text(
                    post,
                    style: TextStyle(fontSize: ScreenUtil().setSp(12)),
                  ),
                  SizedBox(height: ScreenUtil().setHeight(3)),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: ScreenUtil().setSp(11),
                      color: Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
