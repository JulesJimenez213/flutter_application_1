import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/screens/detail_screen.dart';
import 'package:surname_mobprog/widgets/custom_image.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const senders = [
      'Steve Rogers',
      'Tony Stark',
      'Natasha Romanoff',
      'Bruce Banner',
      'Peter Parker',
      'Shuri',
      'Sam Wilson',
      'Carol Danvers',
      'Bucky Barnes',
      'Wanda Maximoff',
    ];
    final notifications = List.generate(20, (index) {
      final sender = senders[index % senders.length];
      final action = index % 3 == 0
          ? 'liked your post'
          : index % 3 == 1
          ? 'commented on your post'
          : 'started following you';
      return (
        sender: sender,
        action: action,
        minutes: (index + 1) * 5,
        avatarAsset: null,
        avatarUrl:
            'https://picsum.photos/seed/notification-avatar-${index + 1}/150/150',
      );
    });

    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final notification = notifications[index];
        final avatarSize = ScreenUtil().setSp(44);
        return ListTile(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) => DetailScreen(
                  userName: notification.sender,
                  postContent: notification.action,
                  date: '${notification.minutes} minutes ago',
                  numOfLikes: 0,
                  profileImageUrl: notification.avatarUrl,
                  imageUrl: null,
                ),
              ),
            );
          },
          contentPadding: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setWidth(16),
            vertical: ScreenUtil().setHeight(6),
          ),
          leading: CircleAvatar(
            radius: avatarSize / 2,
            backgroundColor: linkUpLight,
            child: ClipOval(
              child: SizedBox(
                width: avatarSize,
                height: avatarSize,
                child: CustomImage(
                  assetPath: notification.avatarAsset,
                  imageUrl: notification.avatarUrl,
                  placeholder: Icon(Icons.person, color: linkUpPrimary),
                ),
              ),
            ),
          ),
          title: RichText(
            text: TextSpan(
              style: TextStyle(
                color: Colors.black87,
                fontSize: ScreenUtil().setSp(13),
              ),
              children: [
                TextSpan(
                  text: '${notification.sender} ',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                TextSpan(text: notification.action),
              ],
            ),
          ),
          subtitle: Padding(
            padding: EdgeInsets.only(top: ScreenUtil().setHeight(4)),
            child: CustomText(
              text: '${notification.minutes} minutes ago',
              fontSize: ScreenUtil().setSp(11),
              color: Colors.grey,
            ),
          ),
          trailing: Icon(
            Icons.circle,
            size: ScreenUtil().setSp(8),
            color: linkUpPrimary,
          ),
        );
      },
    );
  }
}
