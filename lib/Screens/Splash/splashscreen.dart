import 'dart:async';
import 'package:flutter/material.dart';
import 'package:instagram_app/Widgets/uihelper.dart';
import '../Login/loginscreen.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => Loginscreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Uihelper.CustomImage(imgurl: "imageicon.png"),
            SizedBox(height: 10),
            Uihelper.CustomImage(imgurl: "instagramlogo.png"),
          ],
        ),
      ),
    );
  }
}
