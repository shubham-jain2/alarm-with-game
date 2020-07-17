import 'dart:math';

import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/game_mixins.dart';
import 'package:flutter/material.dart';

import '../alarm_end_screen.dart';

class SearchPathScreen extends StatefulWidget {
  @override
  _SearchPathScreenState createState() => _SearchPathScreenState();
}

class _SearchPathScreenState extends State<SearchPathScreen> with GameMixins {
  final _startRandom = Random(DateTime.now().millisecondsSinceEpoch);
  final _directionRandom = Random(DateTime.now().millisecondsSinceEpoch);
  static final int _maxRounds = 20, _minRounds = 3;

  var _gameBoardKey = GlobalKey();

  int get _currentScore => _roundsLeft;
  int _roundsLeft = _minRounds;
  final int _incorrectShowDurationOnStart = 3000,
      _incorrectShowDurationOnEnd = 800,
      _roundStartDelay = 800; //millis

  //3=invalid,2=valid
  var items = [
    [1, 1, 1, 1],
    [1, 1, 1, 1],
    [1, 1, 1, 1],
    [1, 1, 1, 1]
  ];
  var correctPath = [
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0, 0, 0, 0],
    [0, 0, 0, 0],
  ];

  @override
  void initState() {
    super.initState();
    _startRound();
  }

  void _startRound({Duration withDelay}) async {
    withDelay ??= Duration(milliseconds: _roundStartDelay);
//    _gameState = 0; //animating
    //Reset the lists
    correctPath = [
      [0, 0, 0, 0],
      [0, 0, 0, 0],
      [0, 0, 0, 0],
      [0, 0, 0, 0],
    ];
    //Reset the lists
    items = [
      [1, 1, 1, 1],
      [1, 1, 1, 1],
      [1, 1, 1, 1],
      [1, 1, 1, 1]
    ];
    _validInputCount = 0;
    if (withDelay != null) await Future.delayed(withDelay);

    _gameState = 1; //initialising
    final startTile = _startRandom.nextInt(8);
    final endTile = _startRandom.nextInt(4);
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
    _totalPathLength = 1;
    while (currX != endX || currY != endY) {
      final directionPref = _directionRandom.nextInt(2); //0=X,1=Y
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
      _totalPathLength++;
    }
    _gameState = 2; //showing correct path
    await _showIncorrectTilesForDuration(
      Duration(milliseconds: _incorrectShowDurationOnStart),
    );
    setState(() {
      _gameState = 3; //waiting for input
      _showNeutralTiles();
    });
  }

  int _gameState = 0;
  int _validInputCount = 0;
  int _totalPathLength = 0;

  _userActionOnTile(int x, int y) async {
    setState(() {
      if (_gameState == 3) {
        bool isCorrectTap = correctPath[y][x] != 0;
        if (isCorrectTap) {
          if (items[x][y] != 2) {
            items[x][y] = 2;
            _validInputCount += 1;
          }
          if (_validInputCount >= _totalPathLength) {
            _roundEnded(true);
          }
        } else {
          _roundEnded(false);
        }
      } else if (_gameState == 5) {
        //when round is ended, we wait for user input to start the new round.
//      _startRound();
      }
    });
  }

  void _roundEnded(bool validPath) async {
    validPath ? doVibrationForCorrect() : doVibrationForWrong();

    _gameState = 4; //showing result
    if (validPath)
      await Future.delayed(Duration(milliseconds: 300));
    else
      await _showIncorrectTilesForDuration(
          Duration(milliseconds: _incorrectShowDurationOnEnd));

    setState(() {
      _gameState = 5; //round finished
      if (validPath) {
        _roundsLeft--;
        if (_roundsLeft <= 0) {
          _gameEnd();
        } else {
          //start a new round automatically here without waiting for user input after round ends in win
          _startRound();
        }
      } else {
        _roundsLeft++;
        if (_roundsLeft >= _maxRounds) {
          _gameEnd();
        } else {
          //start a new round automatically here without waiting for user input after round ends in lose
          _startRound();
        }
      }
    });
  }

  void _gameEnd() {
    _gameState = 6; //game finished
    Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (BuildContext context) => AlarmEndScreen()));
  }

  _showIncorrectTilesForDuration(Duration duration) async {
    setState(() {
      _showIncorrectTiles();
    });
    await Future.delayed(duration);
  }

  void _showIncorrectTiles() {
    correctPath.asMap().forEach((rowIndex, colmns) {
      colmns.asMap().forEach((colIndex, value) {
        if (value == 0) items[colIndex][rowIndex] = 3;
      });
    });
  }

  void _showNeutralTiles() {
    for (var i = 0; i < items.length; i++) {
      for (var j = 0; j < items.length; j++) {
        items[i][j] = 1;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.pathBg), fit: BoxFit.fill)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Container(
            padding: EdgeInsets.only(top: 30),
            alignment: Alignment.center,
//            height: MediaQuery.of(context).size.height * 0.7,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Expanded(
                  flex: 2,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Column(
                        children: <Widget>[
                          Text(
                            "Memory Path",
                            style:
                                AppFont.getCircular20Style(color: Colors.white),
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          Center(
                            child: Text(
                              "Memoriza el camino correcto",
                              textAlign: TextAlign.center,
                              style:
                                  AppFont.getRoboto14Style(color: Colors.white),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    _currentScore.toString(),
                    style: AppFont.getCircular26Style(color: Colors.white),
                  ),
                ),
                Expanded(
                  flex: 9,
                  child: Container(
                    decoration: BoxDecoration(border: Border.all()),
                    child: GestureDetector(
                      onPanStart: (c) {
                        _panGestureOnBoard(c.localPosition);
                      },
                      onPanUpdate: (c) {
                        _panGestureOnBoard(c.localPosition);
                      },
                      child: AnimatedOpacity(
                        duration: Duration(milliseconds: _roundStartDelay),
                        opacity: _gameState == 5 ? 0 : 1.0,
                        child: Container(
                          decoration: BoxDecoration(border: Border.all()),
                          key: _gameBoardKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: this
                                .items
                                .asMap()
                                .map((i, e) => MapEntry(i, _getRowWidget(i, e)))
                                .values
                                .toList(),
                          ),
                        ),
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _getRowWidget(int rowIndex, List<int> items) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: items
          .asMap()
          .map((i, e) => MapEntry(i, _getTileWidget(e)))
          .values
          .toList(),
    );
  }

  Widget _getTileWidget(int item) {
    return Container(
        height: MediaQuery.of(context).size.width * 0.2,
        width: MediaQuery.of(context).size.width * 0.2,
        margin: EdgeInsets.all(2.0),
        child: Stack(
          children: <Widget>[
            (item == 3
                ? Image.asset(AppImages.memoryFalse,
                    height: MediaQuery.of(context).size.width * 0.2,
                    fit: BoxFit.fill)
                : item == 2
                    ? Image.asset(AppImages.memoryTrue,
                        height: MediaQuery.of(context).size.width * 0.2,
                        fit: BoxFit.fill)
                    : Container()),
            Container(
                margin: EdgeInsets.all(0.0),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(10.0),
                  //  color: Colors.black.withOpacity(.1),
                ))
          ],
        ));
  }

  void _panGestureOnBoard(Offset localPosition) {
    final keyContext = _gameBoardKey.currentContext;
    if (keyContext != null) {
      final box = keyContext.findRenderObject() as RenderBox;

      int panY = (localPosition.dy / (box.size.height / 4.0)).floor();
      int panX = (localPosition.dx / (box.size.width / 4.0)).floor();
      if (panY < 4 && panX < 4) _userActionOnTile(panY, panX);
//      print("approx ${box.size.toString()} $localPosition x = $panX y = $panY");
    }
  }
}
