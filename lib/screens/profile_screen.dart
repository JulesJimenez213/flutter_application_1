import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/widgets/custom_button.dart';
import 'package:surname_mobprog/widgets/custom_image.dart';
import 'package:surname_mobprog/widgets/custom_info.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';
import 'package:surname_mobprog/widgets/post_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tabs = TabBar(
      labelColor: linkUpPrimary,
      unselectedLabelColor: Colors.grey,
      indicatorColor: linkUpPrimary,
      tabs: const [
        Tab(text: 'Posts'),
        Tab(text: 'About'),
        Tab(text: 'Photos'),
      ],
    );

    return DefaultTabController(
      length: 3,
      child: NestedScrollView(
        headerSliverBuilder: (context, innerBoxIsScrolled) => [
          SliverToBoxAdapter(child: _profileHeader()),
          SliverPersistentHeader(pinned: true, delegate: _TabBarDelegate(tabs)),
        ],
        body: const TabBarView(
          children: [_PostsTab(), _AboutTab(), _PhotosTab()],
        ),
      ),
    );
  }

  Widget _profileHeader() {
    final avatarSize = ScreenUtil().setSp(88);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              height: ScreenUtil().setHeight(180),
              width: double.infinity,
              child: const CustomImage(
                imageUrl: 'https://picsum.photos/seed/profile-cover/800/400',
                placeholder: Icon(
                  Icons.photo_outlined,
                  color: linkUpPrimary,
                  size: 40,
                ),
              ),
            ),
            Positioned(
              left: ScreenUtil().setWidth(20),
              bottom: -ScreenUtil().setHeight(36),
              child: Container(
                padding: EdgeInsets.all(ScreenUtil().setSp(4)),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child: CircleAvatar(
                  radius: avatarSize / 2,
                  backgroundColor: linkUpLight,
                  child: ClipOval(
                    child: SizedBox(
                      width: avatarSize,
                      height: avatarSize,
                      child: const CustomImage(
                        assetPath: 'assets/images/profile_picture.jpg',
                        placeholder: Icon(
                          Icons.person,
                          color: linkUpPrimary,
                          size: 42,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: ScreenUtil().setHeight(44)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenUtil().setWidth(20)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                text: profileDisplayName,
                fontSize: ScreenUtil().setSp(19),
                color: Colors.black,
                fontWeight: FontWeight.bold,
              ),
              SizedBox(height: ScreenUtil().setHeight(4)),
              CustomText(
                text: profileUsername,
                fontSize: ScreenUtil().setSp(12),
                color: Colors.grey,
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
              Row(
                children: [
                  CustomText(
                    text: '1.2K',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(4)),
                  CustomText(
                    text: 'followers',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(12)),
                  CustomText(
                    text: '850',
                    fontSize: ScreenUtil().setSp(13),
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                  SizedBox(width: ScreenUtil().setWidth(4)),
                  CustomText(
                    text: 'following',
                    fontSize: ScreenUtil().setSp(12),
                    color: Colors.grey,
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(12)),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      buttonName: 'Follow',
                      fontColor: Colors.white,
                      outlineColor: linkUpPrimary,
                      buttonType: 'elevated',
                      onPressed: () {},
                    ),
                  ),
                  SizedBox(width: ScreenUtil().setWidth(10)),
                  Expanded(
                    child: CustomButton(
                      buttonName: 'Message',
                      fontColor: linkUpSecondary,
                      outlineColor: linkUpSecondary,
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenUtil().setHeight(8)),
            ],
          ),
        ),
      ],
    );
  }
}

class _TabBarDelegate extends SliverPersistentHeaderDelegate {
  const _TabBarDelegate(this.tabBar);

  final TabBar tabBar;

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return Container(color: Colors.white, child: tabBar);
  }

  @override
  bool shouldRebuild(covariant _TabBarDelegate oldDelegate) =>
      oldDelegate.tabBar != tabBar;
}

class _PostsTab extends StatelessWidget {
  const _PostsTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.zero,
      children: const [
        PostCard(
          userName: profileDisplayName,
          date: 'Today at 10:30 AM',
          postContent:
              'Enjoying a quiet afternoon and catching up with friends.',
          numOfLikes: 42,
          avatarAsset: 'assets/images/profile_picture.jpg',
          postImageUrl: 'https://picsum.photos/seed/jules-wall/800/450',
        ),
      ],
    );
  }
}

class _AboutTab extends StatelessWidget {
  const _AboutTab();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(vertical: ScreenUtil().setHeight(8)),
      children: const [
        CustomInfo(
          name: 'Works',
          post: 'LinkUp',
          description: 'Building and improving the LinkUp social experience.',
          avatarImage: 'https://picsum.photos/seed/jules-work/100/100',
        ),
        CustomInfo(
          name: 'Education',
          post: 'Information Technology',
          description: 'Learning software development and mobile app design.',
          avatarImage: 'https://picsum.photos/seed/jules-education/100/100',
        ),
        CustomInfo(
          name: 'Hobbies',
          post: 'Technology and photography',
          description: 'Exploring new ideas and sharing moments with friends.',
          avatarImage: 'https://picsum.photos/seed/jules-hobbies/100/100',
        ),
      ],
    );
  }
}

class _PhotosTab extends StatelessWidget {
  const _PhotosTab();

  static const _photoUrls = [
    'https://picsum.photos/seed/jules-photo1/400/400',
    'https://picsum.photos/seed/jules-photo2/400/400',
    'https://picsum.photos/seed/jules-photo3/400/400',
    'https://picsum.photos/seed/jules-photo4/400/400',
    'https://picsum.photos/seed/jules-photo5/400/400',
    'https://picsum.photos/seed/jules-photo6/400/400',
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: EdgeInsets.all(ScreenUtil().setWidth(8)),
      itemCount: _photoUrls.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemBuilder: (context, index) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(ScreenUtil().setSp(8)),
          child: CustomImage(imageUrl: _photoUrls[index]),
        );
      },
    );
  }
}
