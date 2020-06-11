import 'dart:math';

import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';

class SearchPathScreen extends StatefulWidget {
  @override
  _SearchPathScreenState createState() => _SearchPathScreenState();
}

class _SearchPathScreenState extends State<SearchPathScreen> {
  int _currentScore = 0;
  var items = [
    [1, 1, 1, 1],
    [1, 1, 1, 1],
    [1, 1, 1, 1],
    [1, 1, 1, 1]
  ];

  void createFaces() {}

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.pathBg), fit: BoxFit.fill)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PreferredSize(
          preferredSize:
              Size.fromHeight(MediaQuery.of(context).size.height * 0.25),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Column(
                  children: <Widget>[
                    Text(
                      "Memory Path",
                      style: AppFont.getCircular20Style(color: Colors.white),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Center(
                      child: Text(
                        "Memorize the position of the \n dangerous zones",
                        textAlign: TextAlign.center,
                        style: AppFont.getRoboto14Style(color: Colors.white),
                      ),
                    ),
                  ],
                ),
                Text(
                  _currentScore.toString(),
                  style: AppFont.getCircular26Style(color: Colors.white),
                )
              ],
            ),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          //crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Center(
              child: Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: this.items.asMap().map((i, e) => MapEntry(i, emptyBox(i,e))).values.toList(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Row emptyBox(int index, List<int> items ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: items.asMap().map((i, e) => MapEntry(i, getContainer(index, i, e))).values.toList(),
    );
  }

  Widget getContainer(int columnPosition,  int rowPosition, int item) {

      return GestureDetector(
        onTap: () {
setState(() {
  int answer = Random().nextBool() ? 2 : 3;
  this.items[columnPosition][rowPosition] = answer;
});
        },
        child: Container(
            height: MediaQuery.of(context).size.width * 0.2,
            width: MediaQuery.of(context).size.width * 0.2,
            margin: EdgeInsets.all(2.0),
            child: item == 3
                ? Image.asset(AppImages.memoryFalse)
                : item == 2 ? Image.asset(AppImages.memoryTrue) : Container(
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10.0),
                  //  color: Colors.black.withOpacity(.1),
                )
            )),
      );
  }
}
