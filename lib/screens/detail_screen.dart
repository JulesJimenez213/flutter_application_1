import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/widgets/custom_image.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({
    super.key,
    required this.userName,
    required this.postContent,
    required this.date,
    required this.numOfLikes,
    this.imageUrl,
    this.profileImageUrl,
  });

  final String userName;
  final String postContent;
  final String date;
  final int numOfLikes;
  final String? imageUrl;
  final String? profileImageUrl;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late int _likes;
  bool _isLiked = false;

  @override
  void initState() {
    super.initState();
    _likes = widget.numOfLikes;
  }

  void _toggleLike() {
    setState(() {
      _isLiked = !_isLiked;
      _likes += _isLiked ? 1 : -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: linkUpPrimary,
        title: CustomText(
          text: widget.userName,
          fontSize: ScreenUtil().setSp(17),
          color: Colors.black,
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.imageUrl?.trim().isNotEmpty ?? false)
              SizedBox(
                width: double.infinity,
                height: ScreenUtil().setHeight(220),
                child: CustomImage(
                  imageUrl: widget.imageUrl,
                  placeholder: const Icon(Icons.image_outlined),
                ),
              ),
            Padding(
              padding: EdgeInsets.all(ScreenUtil().setSp(12)),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: ScreenUtil().setSp(19),
                    backgroundColor: linkUpLight,
                    child: ClipOval(
                      child: SizedBox(
                        width: ScreenUtil().setSp(38),
                        height: ScreenUtil().setSp(38),
                        child: CustomImage(
                          imageUrl: widget.profileImageUrl,
                          placeholder: const Icon(Icons.person),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: widget.userName,
                          fontSize: ScreenUtil().setSp(15),
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                        ),
                        CustomText(
                          text: widget.date,
                          fontSize: ScreenUtil().setSp(11),
                          color: Colors.grey,
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.more_horiz),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(12),
              ),
              child: CustomText(
                text: widget.postContent,
                fontSize: ScreenUtil().setSp(14),
                color: Colors.black,
              ),
            ),
            SizedBox(height: ScreenUtil().setHeight(12)),
            const Divider(height: 1),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: ScreenUtil().setWidth(12),
                vertical: ScreenUtil().setHeight(8),
              ),
              child: Row(
                children: [
                  TextButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      Icons.thumb_up,
                      color: _isLiked ? linkUpAccent : fbPrimary,
                      size: ScreenUtil().setSp(20),
                    ),
                    label: Text(
                      _likes.toString(),
                      style: TextStyle(
                        color: _isLiked ? linkUpAccent : fbPrimary,
                        fontWeight: FontWeight.bold,
                        fontSize: ScreenUtil().setSp(13),
                      ),
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  OutlinedButton.icon(
                    onPressed: () {},
                    icon: Icon(
                      Icons.chat_bubble_outline,
                      size: ScreenUtil().setSp(19),
                      color: fbPrimary,
                    ),
                    label: Text(
                      'Comment',
                      style: TextStyle(
                        fontSize: ScreenUtil().setSp(13),
                        color: fbPrimary,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(color: Colors.grey.shade400),
                    ),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Share',
                    onPressed: () {},
                    icon: Icon(
                      Icons.ios_share,
                      color: fbPrimary,
                      size: ScreenUtil().setSp(22),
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
