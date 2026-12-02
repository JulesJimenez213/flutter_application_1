import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

class NewsfeedCard extends StatelessWidget {
  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final bool hasImage;
  final String? avatarUrl;
  final String? postImageUrl;

  const NewsfeedCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.hasImage = false,
    this.avatarUrl,
    this.postImageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final screenUtilSp = ScreenUtil().setSp(10);
    final screenUtilWidth = ScreenUtil().setWidth(10);
    final screenUtilFontUserNameSize = ScreenUtil().setSp(15);
    final screenUtilIconSize = ScreenUtil().setSp(15);

    return Card(
      margin: EdgeInsets.all(screenUtilSp),
      child: Padding(
        padding: EdgeInsets.all(screenUtilSp),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(18),
                  backgroundColor: Colors.grey[300],
                  backgroundImage: avatarUrl == null
                      ? null
                      : NetworkImage(avatarUrl!),
                  child: avatarUrl == null
                      ? Icon(
                          Icons.person,
                          size: screenUtilIconSize,
                          color: Colors.grey[700],
                        )
                      : null,
                ),
                SizedBox(width: screenUtilWidth),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      text: userName,
                      fontSize: screenUtilFontUserNameSize,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ), // CustomText
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CustomText(
                          text: date,
                          fontSize: ScreenUtil().setSp(12),
                          color: Colors.grey,
                        ), // CustomText
                        SizedBox(width: ScreenUtil().setWidth(3)),
                        Icon(
                          Icons.public,
                          color: Colors.grey,
                          size: screenUtilIconSize,
                        ), // Icon
                      ],
                    ), // Row
                  ],
                ), // Column
                const Spacer(),
                const Icon(Icons.more_horiz),
              ],
            ), // Row
            SizedBox(height: ScreenUtil().setHeight(5)),
            // post Content
            CustomText(
              text: postContent,
              fontSize: ScreenUtil().setSp(12),
              color: Colors.black,
            ), // CustomText
            SizedBox(height: ScreenUtil().setHeight(5)),
            hasImage == true
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: Image.network(
                        postImageUrl ??
                            'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                        fit: BoxFit.cover,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) {
                            return child;
                          }
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          return const ColoredBox(
                            color: Color(0xFFE0E0E0),
                            child: Center(child: Icon(Icons.broken_image)),
                          );
                        },
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _LikeButton(numOfLikes: numOfLikes, onPressed: () {}),
                _CommentButton(onPressed: () {}),
                _ShareButton(onPressed: () {}),
              ],
            ), // Row
            Row(
              children: [
                CircleAvatar(
                  radius: ScreenUtil().setSp(12),
                  backgroundColor: Colors.grey[300],
                  backgroundImage: avatarUrl == null
                      ? null
                      : NetworkImage(avatarUrl!),
                  child: avatarUrl == null
                      ? Icon(
                          Icons.person,
                          size: ScreenUtil().setSp(13),
                          color: Colors.grey[700],
                        )
                      : null,
                ),
                SizedBox(width: ScreenUtil().setWidth(10)),
                Container(
                  padding: EdgeInsets.fromLTRB(
                    ScreenUtil().setWidth(10),
                    0,
                    0,
                    0,
                  ), // EdgeInsets.fromLTRB
                  alignment: Alignment.centerLeft,
                  height: ScreenUtil().setHeight(25),
                  width: ScreenUtil().setWidth(330),
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.all(
                      Radius.circular(ScreenUtil().setSp(10)),
                    ), // BorderRadius.all
                  ), // BoxDecoration
                  child: CustomText(
                    text: 'Write a comment...',
                    fontSize: ScreenUtil().setSp(11),
                    color: Colors.grey,
                  ), // CustomText
                ), // Container
              ],
            ), // Row
            SizedBox(height: ScreenUtil().setHeight(10)),
            CustomText(
              text: 'View all comments',
              fontSize: ScreenUtil().setSp(12),
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ), // CustomText
          ],
        ), // Column
      ), // Padding
    ); // Card
  }
}

class _LikeButton extends StatelessWidget {
  const _LikeButton({required this.numOfLikes, required this.onPressed});

  final int numOfLikes;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: linkUpPrimary,
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(20)),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(20)),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setWidth(12),
            vertical: ScreenUtil().setHeight(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.thumb_up,
                color: Colors.white,
                size: ScreenUtil().setSp(17),
              ),
              SizedBox(width: ScreenUtil().setWidth(6)),
              Text(
                numOfLikes.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtil().setSp(12),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CommentButton extends StatelessWidget {
  const _CommentButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(Icons.mode_comment_outlined, size: ScreenUtil().setSp(17)),
      label: Text(
        'Comment',
        style: TextStyle(fontSize: ScreenUtil().setSp(11)),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: linkUpSecondary,
        side: BorderSide(color: linkUpSecondary.withValues(alpha: 0.35)),
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(8),
          vertical: ScreenUtil().setHeight(6),
        ),
        minimumSize: Size(0, ScreenUtil().setHeight(36)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Share',
      child: Material(
        color: Colors.grey.shade100,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onPressed,
          customBorder: const CircleBorder(),
          child: Padding(
            padding: EdgeInsets.all(ScreenUtil().setSp(10)),
            child: Icon(
              Icons.ios_share,
              color: linkUpSecondary,
              size: ScreenUtil().setSp(18),
            ),
          ),
        ),
      ),
    );
  }
}
