import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/widgets/post_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const posts = [
      (
        name: 'Steve Rogers',
        content: 'I can do this all day! #AvengersAssemble',
        date: '2 hours ago',
        likes: 10,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: null,
      ),
      (
        name: 'Tony Stark',
        content: 'Starting the day with a new idea.',
        date: 'October 21, 2026',
        likes: 128,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: 'https://picsum.photos/seed/tony-post/800/450',
      ),
      (
        name: 'Natasha Romanoff',
        content: 'A little progress each day adds up to big results.',
        date: 'October 20, 2026',
        likes: 86,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: null,
      ),
      (
        name: 'Bruce Banner',
        content: 'Science and patience make a powerful team.',
        date: 'October 19, 2026',
        likes: 54,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: 'https://picsum.photos/seed/bruce-post/800/450',
      ),
      (
        name: 'Peter Parker',
        content: 'Just finished a great photo walk around the city.',
        date: 'October 18, 2026',
        likes: 215,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: 'https://picsum.photos/seed/peter-post/800/450',
      ),
      (
        name: 'Shuri',
        content: 'Innovation feels even better when shared.',
        date: 'October 17, 2026',
        likes: 342,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: null,
      ),
      (
        name: 'Sam Wilson',
        content: 'Great morning flying over the coast.',
        date: 'October 16, 2026',
        likes: 173,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: 'https://picsum.photos/seed/sam-post/800/450',
      ),
      (
        name: 'Carol Danvers',
        content: 'The sky is never the limit.',
        date: 'October 15, 2026',
        likes: 490,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: null,
      ),
      (
        name: 'Bucky Barnes',
        content: 'New memories, one day at a time.',
        date: 'October 14, 2026',
        likes: 67,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: 'https://picsum.photos/seed/bucky-post/800/450',
      ),
      (
        name: 'Wanda Maximoff',
        content: 'Home is wherever we find our people.',
        date: 'October 13, 2026',
        likes: 405,
        avatarAsset: null,
        postImageAsset: null,
        postImageUrl: null,
      ),
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return PostCard(
          userName: post.name,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          avatarAsset: post.avatarAsset,
          avatarImage:
              'https://picsum.photos/seed/newsfeed-avatar-${index + 1}/150/150',
          postImageAsset: post.postImageAsset,
          postImageUrl: post.postImageUrl,
        );
      },
    );
  }
}
