import 'package:material_ui/material_ui.dart';
import 'package:surname_mobprog/widgets/newsfeed_card.dart';

class NewsfeedScreen extends StatelessWidget {
  const NewsfeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        NewsfeedCard(
          userName: 'Steve Rogers',
          postContent: 'I can do this all day! #AvengersAssemble',
          date: '2 hours ago',
          numOfLikes: 10,
          avatarUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        ), // NewsfeedCard
        NewsfeedCard(
          userName: 'Tony Stark',
          postContent: 'I am Iron Man. #GeniusBillionairePlayboyPhilanthropist',
          date: 'December 1, 2023',
          numOfLikes: 3000,
          hasImage: true,
          avatarUrl:
              'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
        ), // NewsfeedCard
      ],
    ); // ListView
  }
}
