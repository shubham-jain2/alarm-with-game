import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/game_mixins.dart';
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
  int _gameState = 0; //0 waitingForInput, 1 transitioning

  void createFaces({bool byAdd}) {
    if(_gameState==1)
      return;
//    if (byAdd != null) {
      _gameState = 1;
//    }

    Future.delayed(Duration(milliseconds: 1000)).then((value) {
      setState(() {
        if (byAdd != null) {
          if (byAdd) {
            _currentScore += 1;
            _addedCard += 1;
          } else {
            _currentScore -= 1;
          }
        }
        _checkGameEnd();
        happyFace.shuffle();
        sadFace.shuffle();
        List<String> happy = []..addAll(happyFace);
        happy.removeLast();
        List<String> sad = []..addAll(sadFace);
        sad.removeLast();
        _guessFaces.clear();
        _gamesImages = happy + sad;
        _gamesImages.shuffle();
        _gameState = 0;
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
          preferredSize: Size.fromHeight(120),
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(top: 30.0),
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
                        "Toca solo las caras sonrientes",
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
              height: 20,
            ),
            Container(
              height: MediaQuery.of(context).size.height * 0.7,
              child: Center(
                child: AnimatedOpacity(
                  opacity: _gameState == 1 ? 0 : 1.0,
                  duration: Duration(milliseconds: 800),
                  child: Container(
                    margin: EdgeInsets.fromLTRB(20.0, 20.0, 20.0, 40.0),
                    padding: EdgeInsets.all(10.0),
                    decoration: _gamesImages.isEmpty ? BoxDecoration() : BoxDecoration(
                      color: Colors.black.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(14.0),
                      //  color: Colors.black.withOpacity(.1),
                    ),
                    child: Wrap(
                      alignment: WrapAlignment.center,
                      children: _gamesImages
                          .map((e) => GestureDetector(
                              onTap: () {
                                if (_gameState != 0) {
                                  return;
                                }
                                setState(() {
                                  if (this.happyFace.contains(e)) {
                                    if (_guessFaces.contains(e)) {
                                      _guessFaces.remove(e);
                                    } else {
                                      this._guessFaces.add(e);
                                    }
                                    if (_guessFaces.length == 3) {
                                      doVibrationForCorrect();
                                      createFaces(byAdd: false);
                                    }
                                  } else {
                                    doVibrationForWrong();
                                    if (_addedCard == 7) {
                                      Navigator.of(context).pushReplacement(
                                          MaterialPageRoute(
                                              builder: (BuildContext context) {
                                        return AlarmEndScreen();
                                      }));
                                    } else {
                                      createFaces(byAdd: true);
                                    }
                                  }
                                });
                              },
                              child: AnimatedOpacity(
                                  opacity: _guessFaces.contains(e) ? 0.5 : 1.0,
                                  duration: Duration(milliseconds: 100),
                                  child: Image.asset(e, height: MediaQuery.of(context).size.width * 0.3,))))
                          .toList(),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _checkGameEnd() {
    if (_currentScore == 0) {
      Navigator.of(context)
          .pushReplacement(MaterialPageRoute(builder: (BuildContext context) {
        return AlarmEndScreen();
      }));
    }
  }
}
