import 'dart:math';

import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/utils/game_mixins.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';

class SmilesForMiles extends StatefulWidget {
  @override
  _SmilesForMilesState createState() => _SmilesForMilesState();
}

class _SmilesForMilesState extends State<SmilesForMiles> with GameMixins {
  final happyFace = [
    AppImages.face1,
    AppImages.face2,
    AppImages.face3,
    AppImages.face6,
  ];

  final sadFace = [
    AppImages.face4,
    AppImages.face7,
    AppImages.face5,
    AppImages.face8
  ];

  List<String> _gamesImages = [];
  int _currentScore = 4;
  int _addedCard = 4;
  List<String> _guessFaces = [];
  Color gradientStart = Color.fromARGB(51, 0, 0, 0);
  Color gradientEnd = Colors.transparent;

  void createFaces() {
Future.delayed(Duration(milliseconds: 1000)).then((value) {
  setState(() {
    happyFace.shuffle();
    sadFace.shuffle();
    List<String> happy = []..addAll(happyFace);
    happy.removeLast();
    List<String> sad = []..addAll(sadFace);
    sad.removeLast();
    _guessFaces.clear();
    _gamesImages = happy + sad;
    _gamesImages.shuffle();
  });
});


  }

  @override
  Widget build(BuildContext context) {
    if (_gamesImages.isEmpty) {
      createFaces();
    }

    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.smileMilebg), fit: BoxFit.fill)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: PreferredSize(
          preferredSize:
              Size.fromHeight(120),
          child: SafeArea(
            child: Padding(
              padding:  EdgeInsets.only(top: 20.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[


                  Column(
                    children: <Widget>[
                      Text(
                        "Smiles for Miles",
                        style: AppFont.getCircular20Style(color: Colors.white),
                      ),
                      Text(
                        "Touch only the smiling faces",
                        style: AppFont.getRoboto14Style(color: Colors.white),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
        body: Column(
          children: <Widget>[
            Text(
              _currentScore.toString(),
              style: AppFont.getCircular26Style(color: Colors.white),
            ),
            SizedBox(
              height: min(80, MediaQuery.of(context).size.height * 0.5),
            ),
            Center(
              child: Container(
                margin: EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 40.0),
                padding: EdgeInsets.all(10.0),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14.0),
                  //  color: Colors.black.withOpacity(.1),
                ),
                child: Wrap(
                  alignment: WrapAlignment.center,
                  children: _gamesImages
                      .map((e) => GestureDetector(
                          onTap: () {
                            setState(() {
                              if (this.happyFace.contains(e)) {
                                if (_guessFaces.contains(e)) {
                                  _guessFaces.remove(e);
                                } else {
                                  doVibrationForCorrect();
                                  this._guessFaces.add(e);
                                }
                                if (_guessFaces.length == 3) {
                                  _currentScore -= 1;
                                  createFaces();
                                }
                                if (_currentScore == 0) {
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(
                                          builder: (BuildContext context) {
                                    return AlarmEndScreen();
                                  }));
                                }
                              } else {
                                if (_addedCard == 7) {
                                  Navigator.of(context).pushReplacement(
                                      MaterialPageRoute(
                                          builder: (BuildContext context) {
                                    return AlarmEndScreen();
                                  }));
                                }
                                _addedCard += 1;
                                _currentScore += 1;
                                doVibrationForWrong();
                                createFaces();
                              }
                            });
                          },
                          child: AnimatedOpacity(
                              opacity: _guessFaces.contains(e) ? 0.5 : 1.0,
                              duration: Duration(milliseconds: 100),
                              child: Image.asset(e))))
                      .toList(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
