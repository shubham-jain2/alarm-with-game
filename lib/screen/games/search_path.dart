import 'dart:math';

import 'package:behend/screen/games/BaseGameScreen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';

class SearchPathScreenState extends BaseGameScreenState {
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
    await _showIncorrectTilesForDuration(_incorrectShowDurationOnStart);
    setState(() {
      _gameState = 3; //waiting for input
      _showNeutralTiles();
    });
  }

  int _gameState = 0;
  int _redTileState = 0;
  int _redTileFadeDuration = 0;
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
      await _showIncorrectTilesForDuration(_incorrectShowDurationOnEnd);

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
    gameEnd(context);
  }

  _showIncorrectTilesForDuration(int duration) async {
    setState(() {
      _redTileState = 1; //fading in
      _redTileFadeDuration = min(500, (duration / 2.0).floor());
      _showIncorrectTiles();
    });
    await Future.delayed(Duration(milliseconds: _redTileFadeDuration));
    final durationLeft = duration - _redTileFadeDuration;
    if (durationLeft > 500) {
      await Future.delayed(Duration(milliseconds: durationLeft - 500));
    }
    setState(() {
      _redTileState = 2; //fading out
      _redTileFadeDuration = min(500, durationLeft);
    });
    await Future.delayed(Duration(milliseconds: _redTileFadeDuration));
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
  Widget getGameView(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.pathBg), fit: BoxFit.fill)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Container(
            padding: EdgeInsets.only(top: 30),
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Expanded(
                  flex: 2,
                  child: Column(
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
                          "Memoriza el camino correcto",
                          style: AppFont.getRoboto14Style(color: Colors.white),
                          textAlign: TextAlign.center,
                        ),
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
                  child: Wrap(
                    children: <Widget>[
                      Container(
//                        decoration: BoxDecoration(border: Border.all()),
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
//                          decoration: BoxDecoration(border: Border.all()),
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
                    ],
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
    final tileSize = MediaQuery.of(context).size.width * 0.2;
    return Container(
        height: tileSize,
        width: tileSize,
        margin: EdgeInsets.all(2.0),
        child: Stack(
          children: <Widget>[
            Container(
              child: (item == 3
                  ? AnimatedOpacity(
                      duration: Duration(milliseconds: _redTileFadeDuration),
                      child: Image.asset(AppImages.memoryFalse,
                          height: tileSize, fit: BoxFit.fill),
                      opacity: _redTileState == 1 ? 1.0 : 0.0,
                    )
                  : item == 2
                      ? Image.asset(AppImages.memoryTrue,
                          height: tileSize, fit: BoxFit.fill)
                      : Container()),
            ),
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

      final boxHeight = box.size.height;
      final boxWidth = box.size.width;
      int panY = (localPosition.dy / (boxHeight / 4.0)).floor();
      int panX = (localPosition.dx / (boxWidth / 4.0)).floor();
      if (panY < 4 && panX < 4) _userActionOnTile(panY, panX);
//      print("approx ${box.size.toString()} $localPosition x = $panX y = $panY");
    }
  }
}
