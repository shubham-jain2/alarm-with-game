import 'package:behend/screen/games/easy_sort.dart';
import 'package:behend/screen/games/known_color.dart';
import 'package:behend/screen/games/search_path.dart';
import 'package:behend/screen/games/smiles_for_miles.dart';
import 'package:behend/utils/game_mixins.dart';
import 'package:flutter/material.dart';

class BaseGameScreen extends StatefulWidget {
  final games = [
    SearchPathScreenState(),
    EasySortScreenState(),
    SmilesForMilesState(),
    KnownColorScreenState()
  ];

  final gameId;
  final isTestPlay;

  BaseGameScreen({Key key, @required this.gameId, this.isTestPlay = false})
      : super(key: key);

  @override
  BaseGameScreenState createState() => games[this.gameId];
}

abstract class BaseGameScreenState extends State<BaseGameScreen>
    with GameMixins {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () {
        return Future.value(widget.isTestPlay);
      },
      child: getGameView(context),
    );
  }

  @override
  gameEnd(BuildContext context) {
    if (!widget.isTestPlay) {
      return super.gameEnd(context);
    }else{
      Navigator.of(context).pop();
    }
  }

  getGameView(BuildContext context);
}
