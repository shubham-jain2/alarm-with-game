import 'dart:math';

import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/game_mixins.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tindercard/flutter_tindercard.dart';

class EasySortScreen extends StatefulWidget {
  @override
  _EasySortScreenState createState() => _EasySortScreenState();
}

class _EasySortScreenState extends State<EasySortScreen> with GameMixins {
  CardController _controller = CardController();
  int _currentScore = 10;
  int _allTimeScore = 10;
  List<bool> _game = [];
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    if (_game.isEmpty) {
      for (int i = 0; i < 100; i++) {
        _game.add(Random().nextBool());
      }
    }
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.easySortBG), fit: BoxFit.fill)),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              padding: EdgeInsets.all(30),
              height: MediaQuery.of(context).size.height * 0.8,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      Text(
                        "Easy Sort",
                        style: AppFont.getCircular20Style(color: Colors.white),
                      ),
                      Text(
                        "Ordena los objetos a la derecha o a la \n izquierda",
                        style: AppFont.getRoboto12Style(color: Colors.white),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                    ],
                  ),
                  Stack(
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      Positioned(
                          top: 60,
                          bottom: 70,
                          child: SizedBox(
                            width: 200,
                            height: 200,
                            child: Image.asset(
                              AppImages.easySortCardBG,
                            ),
                          )),
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Text(
                            "$_currentScore",
                            style:
                                AppFont.getCircular26Style(color: Colors.white),
                          ),
                          SizedBox(
                            height: 80,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            //crossAxisAlignment: ,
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
                              Expanded(
                                child: AspectRatio(
                                  aspectRatio: 1.0,
                                  child: Container(
                                    padding: EdgeInsets.only(bottom: 30),
                                    child: IgnorePointer(
                                      ignoring: true,
                                      child: TinderSwapCard(
                                        orientation: AmassOrientation.TOP,
                                        totalNum: _game.length,
                                        stackNum: 4,
                                        swipeEdge: 4.0,
                                        maxWidth: 200,
                                        maxHeight: 200,
                                        //MediaQuery.of(context).size.width * 0.9,
                                        minWidth: 50,
                                        //MediaQuery.of(context).size.width * 0.8,
                                        minHeight: 50,
                                        //MediaQuery.of(context).size.width * 0.8,
                                        cardBuilder: (context, index) =>
                                            Container(
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius:
                                                BorderRadius.circular(14.0),
                                          ),
                                          child: Image.asset(
                                            _game[index]
                                                ? AppImages.logo_blue
                                                : AppImages.logo_green,
                                          ),
                                        ),
                                        cardController: _controller,
                                        swipeUpdateCallback:
                                            (DragUpdateDetails details,
                                                Alignment align) {},
                                        swipeCompleteCallback:
                                            (CardSwipeOrientation orientation,
                                                int index) async {
                                          _currentIndex += 1;
                                          if (orientation ==
                                                      CardSwipeOrientation
                                                          .LEFT &&
                                                  _game[index] ||
                                              orientation ==
                                                      CardSwipeOrientation
                                                          .RIGHT &&
                                                  !_game[index]) {
                                            _currentScore -= 1;
                                            if (_currentScore == 0) {
                                              Navigator.of(context)
                                                  .pushReplacement(
                                                      MaterialPageRoute(builder:
                                                          (BuildContext
                                                              context) {
                                                return AlarmEndScreen();
                                              }));
                                            }
                                          } else {
                                            if (_allTimeScore == 30) {
                                              Navigator.of(context)
                                                  .pushReplacement(
                                                      MaterialPageRoute(builder:
                                                          (BuildContext
                                                              context) {
                                                return AlarmEndScreen();
                                              }));
                                            }

                                            _allTimeScore += 1;
                                            _currentScore += 1;
                                          }
                                          setState(() {});

                                          /// Get orientation & index of swiped card!
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                child: Image.asset(AppImages.green_right),
                                onTap: () {
                                  if (_game[_currentIndex])
                                    doVibrationForWrong();
                                  if (!_game[_currentIndex])
                                    doVibrationForCorrect();
                                  _controller.triggerRight();
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
