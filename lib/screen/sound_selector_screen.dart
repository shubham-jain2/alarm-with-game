import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SoundSelectorScreen extends StatefulWidget {
  final selectedSoundName;

  const SoundSelectorScreen({Key key, this.selectedSoundName = ""})
      : super(key: key);

  @override
  _SoundSelectorScreenState createState() =>
      _SoundSelectorScreenState(selectedSoundName);
}

class _SoundSelectorScreenState extends State<SoundSelectorScreen> {
  var _selectedSoundValue;
  var _selectedSoundName;

  _SoundSelectorScreenState(this._selectedSoundName);

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Consumer<AlarmManager>(
        builder: (BuildContext context, AlarmManager value, Widget child) {
          value.getRingtones();
          return Container(
            decoration: BoxDecoration(gradient: getLinerGradient()),
            child: Column(children: [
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
                      Text("Sonido",
                          style: AppFont.getCircular20Style()),
                      Container(
                        width: 20,
                      )
                    ],
                  ),
                  height: 56.0),
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 20.0),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14.0),
                      color: AppColor.appBackgroundColor),
                  child: getFadingEdgeParent(
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.0),
                        child: ListView.builder(
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                return Text(
                                  "Sonido Elegido",
                                  style: AppFont.getRoboto14Style(
                                      color: AppColor.primaryColor,
                                      isBold: true),
                                );
                              }
                              return ListTile(
                                title: Text(
                                  value.ringtones.keys.toList()[index],
                                  style: AppFont.getCircular18Style(),
                                ),
                                leading: Image.asset(AppIcons.music),
                                onTap: () {
                                  setState(() {
                                    _selectedSoundValue = value
                                        .ringtones.values
                                        .toList()[index];
                                    _selectedSoundName =
                                    value.ringtones.keys.toList()[index];
                                  });
                                  Navigator.of(context).pop([
                                    _selectedSoundValue,
                                    _selectedSoundName
                                  ]);
                                },
                                trailing: _selectedSoundName ==
                                    value.ringtones.keys.toList()[index]
                                    ? Icon(Icons.check)
                                    : Container(
                                  width: 1,
                                ),
                              );
                            },
                            itemCount: value.ringtones == null
                                ? 0
                                : value.ringtones.keys.toList().length),
                      ),
                      context),
                ),
              ),
            ]),
          );
        },
      ),
    );
  }
}
