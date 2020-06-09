import 'dart:math';

import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/material.dart';


class SmilesForMiles extends StatefulWidget {

  @override
  _SmilesForMilesState createState() => _SmilesForMilesState();
}

class _SmilesForMilesState extends State<SmilesForMiles> {
  final happyFace = [AppImages.face1, AppImages.face2, AppImages.face3,  AppImages.face6,];

  final sadFace = [AppImages.face4, AppImages.face7, AppImages.face5,AppImages.face8];

  List<String> _gamesImages = [];
  int _currentScore = 3;
  List<String> _guessFaces = [];
  Color gradientStart = Color.fromARGB(51, 0, 0, 0);
  Color gradientEnd = Colors.transparent;

  void createFaces() {
    happyFace.shuffle();
    sadFace.shuffle();
    List<String> happy = []..addAll(happyFace);
    happy.removeLast();

    List<String> sad = []..addAll(sadFace);
    sad.removeLast();
_guessFaces.clear();
_gamesImages = happy + sad;

_gamesImages.shuffle();
  }

  @override
  Widget build(BuildContext context) {
    if (_gamesImages.isEmpty) {
      createFaces();
    }

    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.smileMilebg),
              fit: BoxFit.fill
          )
      ),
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
                      "Smiles for Miles",
                      style:
                      AppFont.getCircular20Style(color: Colors.white),
                    ),
                    Text(
                      "Touch only the smiling faces",
                      style: AppFont.getRoboto14Style(color: Colors.white),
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
  child:   Container(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(14.0),
          color: Colors.black.withOpacity(.1),
    ),
    alignment: Alignment.center,
    width: MediaQuery.of(context).size.width * 0.8,

    child: Wrap(
      alignment: WrapAlignment.center,
      children: _gamesImages.map((e) => GestureDetector(
          onTap: (){
            setState(() {
              if (this.happyFace.contains(e)){
                this._guessFaces.add(e);
                if (_guessFaces.length == 3){
                  _currentScore -= 1;
                  createFaces();
                }
              }else{
                _currentScore += 1;
                createFaces();
              }
            });
          },
          child: ShaderMask(

              shaderCallback: (rect) {
                return LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [gradientStart, gradientEnd],
                ).createShader(
                    Rect.fromLTRB(0, -140, rect.width, rect.height - 20));
              },
              blendMode: BlendMode.darken,

              child: Image.asset(e)))).toList(),
    ),
  ),
)

          ],
        ),
      ),
    );
  }
}
