import 'package:bitgram/Configs/colors.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

CupertinoTabBar customBottomNavigationBar(
    int _currentIndex, Function onTabTapped) {
  return CupertinoTabBar(
      currentIndex: _currentIndex,
      onTap: onTabTapped,
      activeColor: primaryColor,
      items: [
        BottomNavigationBarItem(
          icon: Icon(Icons.contact_mail),
          label: "Contacts",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.message),
          label: "Messages",
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: "Profile",
        ),
      ]);
}
