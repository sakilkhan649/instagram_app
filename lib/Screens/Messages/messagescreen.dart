import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_app/Widgets/uihelper.dart';

class Messagescreen extends StatelessWidget {
  TextEditingController searchController = TextEditingController();
  var arrContent = [
    {
      "img": "profile_two.png",
      "name": "joshua_l",
      "lastmsg": "Have a nice day, bro!",
    },
    {
      "img": "profile_one.png",
      "name": "karennne",
      "lastmsg": "I heard this is a good movie, s…",
    },
    {
      "img": "profile_two.png",
      "name": "martini_rond",
      "lastmsg": "See you on the next meeting!",
    },
    {
      "img": "profile_three.png",
      "name": "andrewww_",
      "lastmsg": "Sounds good 😂😂😂",
    },
    {
      "img": "profile_two.png",
      "name": "joshua_l",
      "lastmsg": "Have a nice day, bro!",
    },
    {
      "img": "profile_four.png",
      "name": "karennne",
      "lastmsg": "I heard this is a good movie, s…",
    },
    {
      "img": "profile_five.png",
      "name": "martini_rond",
      "lastmsg": "See you on the next meeting!",
    },
    {
      "img": "profile_six.png",
      "name": "andrewww_",
      "lastmsg": "Sounds good 😂😂😂",
    },
    {
      "img": "profile_two.png",
      "name": "joshua_l",
      "lastmsg": "Have a nice day, bro!",
    },
    {
      "img": "profile_seven.png",
      "name": "karennne",
      "lastmsg": "I heard this is a good movie, s…",
    },
    {
      "img": "profile_eight.png",
      "name": "martini_rond",
      "lastmsg": "See you on the next meeting!",
    },
    {
      "img": "profile_seven.png",
      "name": "andrewww_",
      "lastmsg": "Sounds good 😂😂😂",
    },
    {
      "img": "profile_two.png",
      "name": "joshua_l",
      "lastmsg": "Have a nice day, bro!",
    },
    {
      "img": "profile_five.png",
      "name": "karennne",
      "lastmsg": "I heard this is a good movie, s…",
    },
    {
      "img": "profile_four.png",
      "name": "martini_rond",
      "lastmsg": "See you on the next meeting!",
    },
    {
      "img": "profile_six.png",
      "name": "andrewww_",
      "lastmsg": "Sounds good 😂😂😂",
    },
    {
      "img": "profile_two.png",
      "name": "joshua_l",
      "lastmsg": "Have a nice day, bro!",
    },
    {
      "img": "profile_two.png",
      "name": "karennne",
      "lastmsg": "I heard this is a good movie, s…",
    },
    {
      "img": "profile_three.png",
      "name": "martini_rond",
      "lastmsg": "See you on the next meeting!",
    },
    {
      "img": "profile_six.png",
      "name": "andrewww_",
      "lastmsg": "Sounds good 😂😂😂",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 88,
        backgroundColor: Colors.black12,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(CupertinoIcons.back),
        ),
        title: Text(
          "Sujal_dave",
          style: TextStyle(
            fontSize: 16,
            color: Color(0XFFF9F9F9),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add, color: Colors.white, size: 28),
          ),
        ],
        centerTitle: true,
      ),
      body: Column(
        children: [
          Row(
            children: [
              SizedBox(width: 20),
              Container(
                height: 40,
                width: 370,
                decoration: BoxDecoration(
                  color: Color(0XFF262626),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 3),
                  child: TextField(
                    controller: searchController,
                    decoration: InputDecoration(
                      hintText: "Search",
                      hintStyle: TextStyle(
                        fontWeight: FontWeight.normal,
                        color: Color(0XFF8E8E93),
                      ),
                      prefixIcon: Uihelper.CustomImage(
                        imgurl: "searchicon.png",
                      ),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemBuilder: (context, index) {
                return ListTile(
                  leading: CircleAvatar(
                    radius: 25,
                    backgroundImage: AssetImage(
                      "assetes/images/${arrContent[index]["img"].toString()}",
                    ),
                  ),
                  title: Text(
                    arrContent[index]["name"].toString(),
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    arrContent[index]["lastmsg"].toString(),
                    style: TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  trailing: Uihelper.CustomImage(imgurl: "cameraicon.png"),
                );
              },
              itemCount: arrContent.length,
            ),
          ),
        ],
      ),
      floatingActionButton: SizedBox(
        height: 60,
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(backgroundColor: Color(0XFF121212)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Uihelper.CustomImage(imgurl: "cameratwo.png"),
              SizedBox(width: 5),
              Text(
                "Camera",
                style: TextStyle(fontSize: 13, color: Color(0XFF3897F0)),
              ),
            ],
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
    );
  }
}
