import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/widgets/newsfeed_card.dart';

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
        hasImage: false,
      ),
      (
        name: 'Tony Stark',
        content: 'Starting the day with a new idea.',
        date: 'October 21, 2026',
        likes: 128,
        hasImage: true,
      ),
      (
        name: 'Natasha Romanoff',
        content: 'A little progress each day adds up to big results.',
        date: 'October 20, 2026',
        likes: 86,
        hasImage: false,
      ),
      (
        name: 'Bruce Banner',
        content: 'Science and patience make a powerful team.',
        date: 'October 19, 2026',
        likes: 54,
        hasImage: true,
      ),
      (
        name: 'Peter Parker',
        content: 'Just finished a great photo walk around the city.',
        date: 'October 18, 2026',
        likes: 215,
        hasImage: true,
      ),
      (
        name: 'Shuri',
        content: 'Innovation feels even better when shared.',
        date: 'October 17, 2026',
        likes: 342,
        hasImage: false,
      ),
      (
        name: 'Sam Wilson',
        content: 'Great morning flying over the coast.',
        date: 'October 16, 2026',
        likes: 173,
        hasImage: true,
      ),
      (
        name: 'Carol Danvers',
        content: 'The sky is never the limit.',
        date: 'October 15, 2026',
        likes: 490,
        hasImage: false,
      ),
      (
        name: 'Bucky Barnes',
        content: 'New memories, one day at a time.',
        date: 'October 14, 2026',
        likes: 67,
        hasImage: true,
      ),
      (
        name: 'Wanda Maximoff',
        content: 'Home is wherever we find our people.',
        date: 'October 13, 2026',
        likes: 405,
        hasImage: false,
      ),
    ];

    return ListView.builder(
      itemCount: posts.length,
      itemBuilder: (context, index) {
        final post = posts[index];
        return NewsfeedCard(
          userName: post.name,
          postContent: post.content,
          date: post.date,
          numOfLikes: post.likes,
          hasImage: post.hasImage,
          avatarUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        );
      },
    );
  }
}
