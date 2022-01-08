import 'package:bitgram/Services/auth_services.dart';
import 'package:bitgram/Src/Home/contacts_screen.dart';
import 'package:bitgram/Src/Home/messages_screen.dart';
import 'package:bitgram/Src/Home/profile_screen.dart';
import 'package:bitgram/Widgets/custom_navigation_bar.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:bitgram/Models/user_model.dart';
import 'package:firebase_core/firebase_core.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({Key key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> children = [
    ContactsScreen(),
    MessagesScreen(),
    ProfileScreen(),
  ];

  @override
  void initState() {
    super.initState();
    // init();
  }

  void onTabTapped(int index) {
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: children[_currentIndex],
        bottomNavigationBar:
            customBottomNavigationBar(_currentIndex, onTabTapped));
  }
}
