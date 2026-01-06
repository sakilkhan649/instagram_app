import 'package:flutter/material.dart';
import 'package:instagram_app/Widgets/uihelper.dart';


class Followingscreen extends StatelessWidget {
  var arrContent = [
    {
      "img": "Oval_one.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "Oval_two.png",
      "txt": "kiero_d, zackjohn and craig_love liked joshua_l photo. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "Oval_three.png",
      "txt": "kiero_d started following craig_love. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_four.png",
      "txt": "craig_love liked 8 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_five.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_six.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_seven.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_eight.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "Oval_one.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "Oval_two.png",
      "txt": "kiero_d, zackjohn and craig_love liked joshua_l photo. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "Oval_three.png",
      "txt": "kiero_d started following craig_love. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_four.png",
      "txt": "craig_love liked 8 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_five.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_six.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_seven.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    },
    {
      "img": "profile_eight.png",
      "txt": "karennne liked 3 posts. 3h",
      "lastimg": "Rectangletwo.png"
    }
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: ListView.builder(
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(top: 20),
                child: ListTile(
                  leading: Uihelper.CustomImage(
                      imgurl: arrContent[index]["img"].toString()),
                  title: Text(arrContent[index]["txt"].toString()),
                  trailing: Uihelper.CustomImage(
                      imgurl: arrContent[index]["lastimg"].toString()),
                ),
              );
            },
            itemCount: arrContent.length,
          ),
        ));
  }
}