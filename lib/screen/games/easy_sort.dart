import 'dart:math';

import 'package:behend/screen/games/BaseGameScreen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tindercard/flutter_tindercard.dart';

class EasySortScreenState extends BaseGameScreenState {
  CardController _controller = CardController();
  int _currentScore = 10;
  int _allTimeScore = 10;
  List<bool> _game = [];
  int _currentIndex = 0;

  @override
  Widget getGameView(BuildContext context) {
    if (_game.isEmpty) {
      for (int i = 0; i < 99; i++) {
        _game.add(Random().nextBool());
      }
    }
    final cardWidth = MediaQuery.of(context).size.width * 0.5;
    final cardBgWidth = cardWidth * 1.2;
    final topGap = 110.0;//cardWidth * 0.5;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.0),
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.easySortBG), fit: BoxFit.fill)),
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
                        "Easy Sort",
                        style: AppFont.getCircular20Style(color: Colors.white),
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Center(
                        child: Text(
                          "Ordena los objetos a la derecha o a la \n izquierda",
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
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      Container(
                        padding: EdgeInsets.only(top: topGap / 2.0),
//                        decoration: BoxDecoration(border: Border.all()),
                        child: Image.asset(
                          AppImages.easySortCardBG,
                          width: cardBgWidth,
                          height: cardBgWidth,
//                          fit: BoxFit.fitHeight,
                        ),
                      ),
                      Container(
//                        decoration: BoxDecoration(border: Border.all()),
                        padding: EdgeInsets.only(top: topGap),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: <Widget>[
                            GestureDetector(
                                child: Image.asset(AppImages.blue_left),
                                onTap: () {
                                  if (!_game[_currentIndex])
                                    doVibrationForWrong();
                                  if (_game[_currentIndex])
                                    doVibrationForCorrect();
                                  _controller.triggerLeft();
                                }),
                            Container(
                              height: cardWidth,
                              width: cardWidth,
//                              decoration: BoxDecoration(border: Border.all()),
                              child: IgnorePointer(
                                ignoring: true,
                                child: AspectRatio(
                                  aspectRatio: 1.0,
                                  child: TinderSwapCard(
                                    orientation: AmassOrientation.TOP,
                                    totalNum: _game.length,
                                    stackNum: 5,
                                    swipeEdge: 5.0,
                                    maxWidth: cardWidth,
                                    maxHeight: cardWidth,
                                    //MediaQuery.of(context).size.width * 0.9,
                                    minWidth: cardWidth - 50.0,
                                    //MediaQuery.of(context).size.width * 0.8,
                                    minHeight: cardWidth - 50.0,
                                    //MediaQuery.of(context).size.width * 0.8,
                                    cardBuilder: (context, index) {
                                      return _getCardWidget(index);
                                    },
                                    cardController: _controller,
                                    swipeCompleteCallback: _cardChanged,
                                  ),
                                ),
                              ),
                            ),
                            GestureDetector(
                              child: Image.asset(AppImages.green_right),
                              onTap: () {
                                if (_game[_currentIndex]) doVibrationForWrong();
                                if (!_game[_currentIndex])
                                  doVibrationForCorrect();
                                _controller.triggerRight();
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  _cardChanged(CardSwipeOrientation orientation, int index) async {
    _currentIndex += 1;
    if (orientation == CardSwipeOrientation.LEFT && _game[index] ||
        orientation == CardSwipeOrientation.RIGHT && !_game[index]) {
      _currentScore -= 1;
      if (_currentScore == 0) {
        gameEnd(context);
      }
    } else {
      if (_allTimeScore == 30) {
        gameEnd(context);
      }

      _allTimeScore += 1;
      _currentScore += 1;
    }
    setState(() {});

    /// Get orientation & index of swiped card!
  }

  _getCardWidget(int index) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30.0),
      ),
      child: Image.asset(
        _game[index] ? AppImages.logo_blue : AppImages.logo_green,
      ),
    );
  }
}
