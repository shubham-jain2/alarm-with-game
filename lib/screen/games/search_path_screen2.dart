import 'dart:math';

import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';

class SearchPathScreen2 extends StatefulWidget {
  @override
  _SearchPathScreen2State createState() => _SearchPathScreen2State();
}

class _SearchPathScreen2State extends State<SearchPathScreen2> {
  final startRandom = Random(DateTime.now().millisecondsSinceEpoch);
  final endRandom = Random(DateTime.now().millisecondsSinceEpoch);
  final directionRandom = Random(DateTime.now().millisecondsSinceEpoch);
  int _currentScore = 0;
  final items = [
    [1, 1, 1, 1],
    [1, 1, 1, 1],
    [1, 1, 1, 1],
    [1, 1, 1, 1],
  ];
  var correctPath = [
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0, 0, 0, 0],
  ];

  void createFaces() {}

  void roundStart() {
    correctPath = [
      [0, 0, 0, 0],
      [0, 0, 0, 0],
      [0, 0, 0, 0],
      [0, 0, 0, 0],
    ];
    final startTile = startRandom.nextInt(8);
    final endTile = startRandom.nextInt(4);
    var currX = startTile < 4 ? 0 : (startTile - 4);
    var currY = startTile > 3 ? 0 : startTile;
    int endX, endY;
    if (currX == 0) {
      endX = 3;
      endY = endTile;
    } else {
      endY = 3;
      endX = endTile;
    }
    correctPath[currX][currY] = 1;
    while (currX != endX || currY != endY) {
      final directionPref = directionRandom.nextInt(2); //0=X,1=Y
      final nextPossibleX = currX + (endX - currX).sign;
      final nextPossibleY = currY + (endY - currY).sign;
      if (nextPossibleX == currX) {
        currY = nextPossibleY;
      } else if (nextPossibleY == currY) {
        currX = nextPossibleX;
      } else {
        if (directionPref == 0)
          currX = nextPossibleX;
        else
          currY = nextPossibleY;
      }

      correctPath[currX][currY] = 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    roundStart();
    var i = 0;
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
                  children: this.items.map((e) => emptyBox(e, i++)).toList(),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Row emptyBox(List<int> items, y) {
    var i = 0;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: items.map((e) => getContainer(e, i++, y)).toList(),
    );
  }

  Widget getContainer(val, y, x) {
    val = correctPath[x][y];
    val = val == 0 ? 1 : 2;
    return GestureDetector(
      onTap: () {
        setState(() {
          items[x][y] = (items[x][y] + 1 % 4);
        });
      },
      child: Container(
        height: MediaQuery.of(context).size.width * 0.2,
        width: MediaQuery.of(context).size.width * 0.2,
        margin: EdgeInsets.all(2.0),
        decoration: BoxDecoration(
          color: val == 1
              ? Colors.black.withOpacity(0.2)
              : (val == 2
                  ? Colors.orange.withOpacity(1)
                  : Colors.white.withOpacity(1)),
          borderRadius: BorderRadius.circular(10.0),
          //  color: Colors.black.withOpacity(.1),
        ),
      ),
    );
  }
}
