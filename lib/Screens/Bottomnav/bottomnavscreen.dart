import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_app/Screens/Heartscreen/heartscreen.dart';
import 'package:instagram_app/Screens/Homescreen/homescreen.dart';
import 'package:instagram_app/Screens/Postscreen/postscreen.dart';
import 'package:instagram_app/Screens/Profilescreen/profilescreen.dart';
import 'package:instagram_app/Screens/Searchscreen/searchscreen.dart';

class Bottomnavscreen extends StatefulWidget {
  const Bottomnavscreen({super.key});

  @override
  State<Bottomnavscreen> createState() => _BottomnavscreenState();
}

class _BottomnavscreenState extends State<Bottomnavscreen> {

  int currentIndex = 0;
  List<Widget> pages = [
    Homescreen(),
    Searchscreen(),
    Postscreen(),
    Heartscreen(),
    Profilescreen()
  ];



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.white,
        selectedLabelStyle: TextStyle(color: Colors.white),
        unselectedLabelStyle: TextStyle(color: Colors.grey),
        unselectedItemColor: Colors.grey,
        backgroundColor: Colors.black,

        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
              icon: Icon(Icons.home),label: "Home"),
          BottomNavigationBarItem(
              icon:  Icon(Icons.search),label: "Search"),
          BottomNavigationBarItem(
              icon:  Icon(CupertinoIcons.plus_app),label: "Post"),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.heart),label: "Heart"),
          BottomNavigationBarItem(
              icon: Icon(Icons.person),label: "Profile"),
        ],
      ),
      body: IndexedStack(
        children: pages,
        index: currentIndex,
      ),
    );
  }
}



