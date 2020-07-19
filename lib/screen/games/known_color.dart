import 'package:behend/provider/game/known_color_provider.dart';
import 'package:behend/screen/games/BaseGameScreen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/game_mixins.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tindercard/flutter_tindercard.dart';
import 'package:provider/provider.dart';

class KnownColorScreenState extends BaseGameScreenState {
  CardController _controller = CardController();

  @override
  Widget getGameView(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => KnownColorProvider(),
      child: Consumer<KnownColorProvider>(
        builder:
            (BuildContext context, KnownColorProvider value, Widget child) {
          if (value.gameShouldEnd) {
            gameEnd(context);
//            return Container();
          }
          if (!value.isShuffled) {
            value.initGame();
          }
          return Container(
            decoration: BoxDecoration(
                image: DecorationImage(
                    image: AssetImage(AppImages.knownColorbg),
                    fit: BoxFit.fill)),
            child: Scaffold(
              backgroundColor: Colors.transparent,
              body: SafeArea(
                child: Container(
                  padding: EdgeInsets.only(top: 30),
                  height: MediaQuery.of(context).size.height * 0.8,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: <Widget>[
                          Column(
                            children: <Widget>[
                              Text(
                                "Known Color",
                                style: AppFont.getCircular20Style(
                                    color: Colors.white),
                              ),
                              Text(
                                "El color escrito es el color pintado??",
                                style: AppFont.getRoboto14Style(
                                    color: Colors.white),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.0,
                          ),
                          Text(
                            value.currentScore.toString(),
                            style:
                                AppFont.getCircular26Style(color: Colors.white),
                          )
                        ],
                      ),
                      Column(
                        children: <Widget>[
                          Container(
                            height: 150,
                            width: 300,
                            child: IgnorePointer(
                              ignoring: true,
                              child: TinderSwapCard(
                                animDuration: 200,
                                orientation: AmassOrientation.RIGHT,
                                totalNum: value.getTotalNumber(),
                                stackNum: 2,
                                swipeEdge: 4.0,
                                maxWidth: 300,
                                maxHeight: 150,
                                //MediaQuery.of(context).size.width * 0.9,
                                minWidth: 299,
                                //MediaQuery.of(context).size.width * 0.8,
                                minHeight: 75,
                                //MediaQuery.of(context).size.width * 0.8,
                                cardBuilder: (context, index) {
                                  print(index);
                                  return Container(
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(14.0),
                                          border: Border.all(
                                              color:
                                                  Colors.black.withOpacity(0.3),
                                              width: 5.0),
                                          color: Colors.white),
                                      child: Center(
                                          child: Text(
                                        value.getItem(index).name,
                                        style: AppFont.getCircular40Style(
                                            color: value.getItem(index).color,
                                            isBold: true),
                                      )));
                                },
                                cardController: _controller,
                                swipeUpdateCallback: (DragUpdateDetails details,
                                    Alignment align) {},
                                swipeCompleteCallback:
                                    (CardSwipeOrientation orientation,
                                        int index) {
                                  value.userSelected(
                                      orientation == CardSwipeOrientation.LEFT,
                                      index,
                                      context);

                                  /// Get orientation & index of swiped card!
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          GestureDetector(
                            onTap: () => _controller.triggerRight(),
                            child: Container(
                              width: 72,
                              height: 56,
                              decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.1),
                                      spreadRadius: 10,
                                      blurRadius: 7,
                                      offset: Offset(
                                          0, 3), // changes position of shadow
                                    ),
                                  ],
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.0)),
                              child: Icon(
                                Icons.clear,
                                color: AppColor.appRedColor,
                              ),
                            ),
                          ),
                          SizedBox(
                            width: 30,
                          ),
                          GestureDetector(
                            onTap: () => _controller.triggerLeft(),
                            child: Container(
                              width: 72,
                              height: 56,
                              decoration: BoxDecoration(
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.1),
                                      spreadRadius: 10,
                                      blurRadius: 7,
                                      offset: Offset(
                                          0, 3), // changes position of shadow
                                    ),
                                  ],
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(10.0)),
                              child: Icon(
                                Icons.check,
                                color: Colors.green,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
