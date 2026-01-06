import 'package:flutter/material.dart';

class Postscreenprofile extends StatelessWidget {
  var arrContent = [
    {
      "img":
          "https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg",
    },
    {
      "img":
          "https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg",
    },
    {
      "img":
          "https://cdn.pixabay.com/photo/2021/08/25/20/42/field-6574455_640.jpg",
    },
    {
      "img":
          "https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg",
    },
    {
      "img":
          "https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg",
    },
    {
      "img":
          "https://cdn.pixabay.com/photo/2021/08/25/20/42/field-6574455_640.jpg",
    },
    {
      "img":
          "https://images.pexels.com/photos/674010/pexels-photo-674010.jpeg?cs=srgb&dl=pexels-anjana-c-169994-674010.jpg&fm=jpg",
    },
    {
      "img":
          "https://letsenhance.io/static/73136da51c245e80edc6ccfe44888a99/396e9/MainBefore.jpg",
    },
    {
      "img":
          "https://cdn.pixabay.com/photo/2021/08/25/20/42/field-6574455_640.jpg",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GridView.builder(
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
        ),
        itemBuilder: (context, index) {
          return Container(
            clipBehavior: Clip.antiAlias,
            height: 124,
            width: 124,
            decoration: BoxDecoration(),
            child: Image.network(
              arrContent[index]["img"].toString(),
              fit: BoxFit.cover,
            ),
          );
        },
        itemCount: arrContent.length,
      ),
    );
  }
}
