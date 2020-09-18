import 'package:behend/get_app_bar.dart';
import 'package:behend/main.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/games/BaseGameScreen.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/app_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameSelectorScreen extends StatefulWidget {
  final selectedGameName, selectedGameType;

  const GameSelectorScreen(
      {Key key, this.selectedGameName = "", this.selectedGameType = -1})
      : super(key: key);

  @override
  _GameSelectorScreenState createState() =>
      _GameSelectorScreenState(selectedGameName, selectedGameType);
}

class _GameSelectorScreenState extends State<GameSelectorScreen> {
  var _selectedGameName, _selectedGameType;

  final List<String> _subtitles = [
    "Memoriza el camino correcto",
    "Ordena los objetos a la derecha o a la izquierda",
    "Toca solo las caras sonrientes",
    "El color escrito es el color pintado?",
    "Juega al azar todos los días"
  ];

  final List<String> _images = [
    AppIcons.memory_path,
    AppIcons.easySort,
    AppIcons.smilesForMiles,
    AppIcons.knownColor,
    AppIcons.surpriseMe,
  ];

  final List<Color> _colors = [
    AppColor.appDarkPinkColor,
    AppColor.appRedColor,
    AppColor.appBlueColor,
    AppColor.appYellowColor,
    AppColor.primaryColor
  ];

  _GameSelectorScreenState(this._selectedGameName, this._selectedGameType);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AlarmProvider>(
        builder: (BuildContext context, AlarmProvider provider, Widget child) {
          return Container(
            // decoration: BoxDecoration(
            //   gradient: getLinerGradient(),
            // ),
            child: Column(
              children: <Widget>[
                getAppBarWidget(
                    context,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        IconButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          icon: Icon(
                            Icons.keyboard_backspace,
                            color: AppColor.appGreyColor,
                          ),
                        ),
                        Text("Juego", style: AppFont.getCircular20Style()),
                        Container(
                          width: 20,
                        )
                      ],
                    ),
                    height: 56.0),
                Expanded(
                  child: Container(
                    height: MediaQuery.of(context).size.height,
                    width: MediaQuery.of(context).size.width * 0.9,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14.0),
                        color: AppColor.appBackgroundColor),
                    padding: EdgeInsets.only(top: 20.0),
                    child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: AppStrings.gameTitles.length,
                        itemBuilder: (context, position) {
                          return ListTile(
                            title: Text(
                              AppStrings.gameTitles[position],
                              style: AppFont.getCircular18Style(),
                            ),
                            subtitle: Text(
                              _subtitles[position],
                              style: AppFont.getRoboto14Style(
                                  color: AppColor.appGreyColor),
                            ),
                            leading: Image.asset(
                              _images[position],
                              color: _colors[position],
                            ),
                            onTap: () {
//                                int index = position;
//                                if (position == 4) {
//                                  index = Random().nextInt(position);
//                                }
//                                Navigator.push(
//                                  context,
//                                  MaterialPageRoute(builder: (context) => games[index]),
//                                );
                              setState(() {
                                _selectedGameType = position;
                                _selectedGameName =
                                    AppStrings.gameTitles[position];
                              });
                              Navigator.of(context).pop([
                                _selectedGameType.toString(),
                                _selectedGameName
                              ]);
                            },
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                (_selectedGameType == position &&
                                        (_selectedGameName ?? "").isNotEmpty
                                    ? Icon(Icons.check)
                                    : Container(
                                        width: 1,
                                      )),
                                isInDebugMode
                                    ? IconButton(
                                        onPressed: () {
                                          _startGame(position);
                                        },
                                        icon: Icon(Icons.play_circle_filled),
                                      )
                                    : Container(
                                        width: 1,
                                      )
                              ],
                            ),
                          );
                        }),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _startGame(int position) {
    if (position > 3) return;
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (BuildContext context) {
      return BaseGameScreen(
        gameId: position,
        isTestPlay: true,
      );
    }));
  }
}
