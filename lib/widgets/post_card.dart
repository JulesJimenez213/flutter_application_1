import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/screens/detail_screen.dart';
import 'package:surname_mobprog/widgets/custom_image.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    this.numOfLikes = 0,
    this.avatarAsset,
    this.avatarImage,
    this.postImageAsset,
    this.postImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? avatarAsset;
  final String? avatarImage;
  final String? postImageAsset;
  final String? postImageUrl;

  bool get _hasPostImage =>
      (postImageAsset?.trim().isNotEmpty ?? false) ||
      (postImageUrl?.trim().isNotEmpty ?? false);

  Widget _avatar(double diameter) {
    return CircleAvatar(
      radius: diameter / 2,
      backgroundColor: linkUpLight,
      child: ClipOval(
        child: SizedBox(
          width: diameter,
          height: diameter,
          child: CustomImage(
            assetPath: avatarAsset,
            imageUrl: avatarImage,
            placeholder: Icon(Icons.person, color: linkUpPrimary),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final spacing = ScreenUtil().setSp(10);
    final iconSize = ScreenUtil().setSp(16);

    return Card(
      margin: EdgeInsets.all(spacing),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => DetailScreen(
                userName: userName,
                postContent: postContent,
                date: date,
                numOfLikes: numOfLikes,
                imageUrl: postImageUrl ?? postImageAsset,
                profileImageUrl: avatarImage ?? avatarAsset,
              ),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(spacing),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _avatar(ScreenUtil().setSp(38)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        Row(
                          children: [
                            CustomText(
                              text: date,
                              fontSize: ScreenUtil().setSp(12),
                              color: Colors.grey,
                            ),
                            SizedBox(width: ScreenUtil().setWidth(3)),
                            Icon(
                              Icons.public,
                              color: Colors.grey,
                              size: iconSize,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              CustomText(
                text: postContent,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.black,
              ),
              if (_hasPostImage) ...[
                SizedBox(height: ScreenUtil().setHeight(8)),
                ClipRRect(
                  borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: CustomImage(
                      assetPath: postImageAsset,
                      imageUrl: postImageUrl,
                    ),
                  ),
                ),
              ],
              Row(
                children: [
                  _LikeButton(numOfLikes: numOfLikes),
                  const Spacer(),
                  const _CommentButton(),
                  const Spacer(),
                  const _ShareButton(),
                ],
              ),
              Row(
                children: [
                  _avatar(ScreenUtil().setSp(24)),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Container(
                      alignment: Alignment.centerLeft,
                      height: ScreenUtil().setHeight(30),
                      padding: EdgeInsets.symmetric(
                        horizontal: ScreenUtil().setWidth(10),
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(
                          ScreenUtil().setSp(10),
                        ),
                      ),
                      child: CustomText(
                        text: 'Write a comment...',
                        fontSize: ScreenUtil().setSp(11),
                        color: Colors.grey,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(10)),
              CustomText(
                text: 'View all comments',
                fontSize: ScreenUtil().setSp(12),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LikeButton extends StatelessWidget {
  const _LikeButton({required this.numOfLikes});

  final int numOfLikes;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: fbPrimary,
      borderRadius: BorderRadius.circular(ScreenUtil().setSp(24)),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(ScreenUtil().setSp(24)),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenUtil().setWidth(14),
            vertical: ScreenUtil().setHeight(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.thumb_up,
                color: Colors.white,
                size: ScreenUtil().setSp(21),
              ),
              SizedBox(width: ScreenUtil().setWidth(7)),
              Text(
                numOfLikes.toString(),
                style: TextStyle(
                  color: Colors.white,
                  fontSize: ScreenUtil().setSp(14),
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
  const _CommentButton();

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: () {},
      icon: Icon(Icons.chat_bubble_outline, size: ScreenUtil().setSp(19)),
      label: Text(
        'Comment',
        style: TextStyle(fontSize: ScreenUtil().setSp(13)),
      ),
      style: OutlinedButton.styleFrom(
        foregroundColor: Colors.black87,
        side: BorderSide(color: Colors.grey.shade400),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(22)),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: ScreenUtil().setWidth(12),
          vertical: ScreenUtil().setHeight(7),
        ),
        minimumSize: Size(0, ScreenUtil().setHeight(38)),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}

class _ShareButton extends StatelessWidget {
  const _ShareButton();

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Share',
      onPressed: () {},
      padding: EdgeInsets.all(ScreenUtil().setSp(8)),
      constraints: BoxConstraints(
        minWidth: ScreenUtil().setWidth(40),
        minHeight: ScreenUtil().setHeight(40),
      ),
      icon: Icon(
        Icons.ios_share,
        color: Colors.black87,
        size: ScreenUtil().setSp(22),
      ),
    );
  }
}
