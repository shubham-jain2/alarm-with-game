import 'package:behend/provider/game/easy_sort_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:flutter_tindercard/flutter_tindercard.dart';
import 'package:provider/provider.dart';

class EasySortScreen extends StatelessWidget {
  CardController _controller = CardController();

  @override
  Widget build(BuildContext context) {

    return ChangeNotifierProvider(
      create: (_) => EasySortProvider(),
      child: Consumer<EasySortProvider>(
        builder: (BuildContext context, EasySortProvider value, Widget child) {
          if(value.card.isEmpty){
            value.initGame();
          }
          return Scaffold(
            backgroundColor: AppColor.appRedColor,
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(120.0),
              child: SafeArea(
                child: Column(
                  children: <Widget>[
                    Text("Easy Sort", style: AppFont.getCircular20Style(color: Colors.white),),
                    Text("Sort the objects correctly to the right or left", style:  AppFont.getRoboto12Style(color: Colors.white),),
                    SizedBox(height: 20,),
                    Text("${value.currentScore}", style: AppFont.getCircular26Style(color: Colors.white),),
                  ],
                ),
              ),
            ),
            body: Align(
              alignment: Alignment.center,
              child: Container(
                padding: EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //crossAxisAlignment: ,
                  children: <Widget>[
                    GestureDetector(
                      child: Image.asset(AppImages.blue_left),
                      onTap: () => _controller.triggerLeft(),
                    ),
                    Expanded(
                      child: AspectRatio(
                        aspectRatio: 1.0,
                        child: Container(
                          padding: EdgeInsets.only(bottom: 30),
                          child: TinderSwapCard(

                            orientation: AmassOrientation.TOP,
                            totalNum: value.card.length,
                            stackNum: 5,
                            swipeEdge: 4.0,
                            maxWidth: 200,
                            maxHeight: 200,//MediaQuery.of(context).size.width * 0.9,
                            minWidth: 50,//MediaQuery.of(context).size.width * 0.8,
                            minHeight: 50,//MediaQuery.of(context).size.width * 0.8,
                            cardBuilder: (context, index) => Container(

                              decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [Colors.white.withOpacity(0.2), Colors.white],
                                    stops: [0.0, 0.1],
                                  ),
                                borderRadius: BorderRadius.circular(14.0),

                              ),
                              child: Image.asset(value.card[index].isEven ?  AppImages.logo_blue: AppImages.logo_green,),
                            ),
                            cardController: _controller,
                            swipeUpdateCallback:
                                (DragUpdateDetails details, Alignment align) {

                            },
                            swipeCompleteCallback:
                                (CardSwipeOrientation orientation, int index) {
                              print(index);
                              value.setCurrentScore(index);
                              value.isSelected(orientation == CardSwipeOrientation.RIGHT);
                              /// Get orientation & index of swiped card!
                            },
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      child: Image.asset(AppImages.green_right),
                      onTap: () => _controller.triggerRight(),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }


}
