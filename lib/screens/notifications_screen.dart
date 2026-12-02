import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notifications = List.generate(20, (index) {
      final sender = [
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
      ][index % 10];
      final action = index % 3 == 0
          ? 'liked your post'
          : index % 3 == 1
          ? 'commented on your post'
          : 'started following you';
      return (sender: sender, action: action, minutes: (index + 1) * 5);
    });

    return ListView.separated(
      itemCount: notifications.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return ListTile(
          contentPadding: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setWidth(16),
            vertical: ScreenUtil().setHeight(6),
          ),
          leading: CircleAvatar(
            radius: ScreenUtil().setSp(22),
            backgroundColor: linkUpLight,
            child: Icon(Icons.person, color: linkUpPrimary),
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
