import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:surname_mobprog/constants.dart';
import 'package:surname_mobprog/screens/newsfeed_screen.dart';
import 'package:surname_mobprog/screens/notifications_screen.dart';
import 'package:surname_mobprog/screens/profile_screen.dart';
import 'package:surname_mobprog/widgets/custom_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final PageController _pageController = PageController();

  void _onTappedBar(int value) {
    setState(() {
      _selectedIndex = value;
    });
    _pageController.jumpToPage(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: linkUpPrimary,
        shadowColor: linkUpLight,
        elevation: 2,
        title: CustomText(
          text: _selectedIndex == 0
              ? 'LinkUp'
              : _selectedIndex == 1
              ? 'Notifications'
              : profileDisplayName,
          fontSize: ScreenUtil().setSp(25),
          color: linkUpPrimary,
          fontWeight: FontWeight.w700,
        ), // CustomText
      ), // AppBar
      body: PageView(
        controller: _pageController,
        children: const <Widget>[
          NewsfeedScreen(),
          NotificationsScreen(),
          ProfileScreen(),
        ],
        onPageChanged: (page) {
          setState(() {
            _selectedIndex = page;
          });
        },
      ), // PageView
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        showUnselectedLabels: false,
        showSelectedLabels: false,
        onTap: _onTappedBar,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Notifications',
          ), // BottomNavigationBarItem
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
        selectedItemColor: linkUpPrimary,
        unselectedItemColor: linkUpAccent,
        currentIndex: _selectedIndex,
      ), // BottomNavigationBar
    ); // Scaffold
  }
}
