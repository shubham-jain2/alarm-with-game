import 'package:behend/provider/game/known_color_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tindercard/flutter_tindercard.dart';
import 'package:provider/provider.dart';

class KnownColorScreen extends StatelessWidget {
  CardController _controller = CardController();

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => KnownColorProvider(),
      child: Consumer<KnownColorProvider>(
        builder:
            (BuildContext context, KnownColorProvider value, Widget child) {
          return Scaffold(
            backgroundColor: AppColor.appYellowColor,
            appBar: PreferredSize(
              preferredSize:
                  Size.fromHeight(MediaQuery.of(context).size.height * 0.3),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Text(
                          "Known color",
                          style:
                              AppFont.getCircular20Style(color: Colors.white),
                        ),
                        Text(
                          "The color written is the color painted?",
                          style: AppFont.getRoboto14Style(color: Colors.white),
                        ),
                      ],
                    ),
                    Text(
                      value.currentScore.toString(),
                      style: AppFont.getCircular20Style(color: Colors.white),
                    )
                  ],
                ),
              ),
            ),
            body: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              //crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(
                  height: 100,
                ),
                Container(
                  height: 150,
                  width: 300,
                  child: TinderSwapCard(
                    animDuration: 200,
                    orientation: AmassOrientation.BOTTOM,
                    totalNum: value.getTotalNumber(),
                    stackNum: 3,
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
                              borderRadius: BorderRadius.circular(14.0),
                              border: Border.all(
                                  color: Colors.black.withOpacity(0.4),
                                  width: 5.0),
                              color: Colors.white),
                          child: Center(
                              child: Text(
                            value.getItem(index).name,
                            style: AppFont.getCircular40Style(
                                color: value.getItem(index).color),
                          )));
                    },
                    cardController: _controller,
                    swipeUpdateCallback:
                        (DragUpdateDetails details, Alignment align) {},
                    swipeCompleteCallback:
                        (CardSwipeOrientation orientation, int index) {
value.userSelected(orientation == CardSwipeOrientation.LEFT, index);

                      /// Get orientation & index of swiped card!
                    },
                  ),
                ),
                SizedBox(height: 60,),
                Padding(
                  padding: EdgeInsets.only(
                    left: MediaQuery.of(context).size.width * 0.2,
                    right: MediaQuery.of(context).size.width * 0.2,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  offset: Offset(0, 3), // changes position of shadow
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
                                  offset: Offset(0, 3), // changes position of shadow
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
                  ),
                )
              ],
            ),
          );
        },
      ),
    );
  }
}
