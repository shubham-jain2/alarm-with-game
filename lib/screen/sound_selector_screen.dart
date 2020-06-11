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
    return Container(
      child: Scaffold(
        body: Consumer<SettingProvider>(builder: (context, model, child) {
          return Consumer<AlarmManager>(
            builder: (BuildContext context, AlarmManager value, Widget child) {
              value.getRingtones();
              return Container(
                decoration: BoxDecoration(gradient: getLinerGradient(model)),
                child: Column(children: [
                  AppBar(
                    title: Text("Sound", style: AppFont.getCircular20Style()),
                    centerTitle: true,
                    backgroundColor: Colors.transparent,
                    elevation: 0.0,
                    iconTheme: IconThemeData(color: AppColor.appGreyColor),
                  ),
                  Expanded(
                    child: Container(
                      width: MediaQuery.of(context).size.width * 0.9,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14.0),
                          color: AppColor.appBackgroundColor),
                      child: Padding(
                        padding: EdgeInsets.only(left: 20.0),
                        child: ListView.builder(
                            itemBuilder: (context, index) {
                              if (index == 0) {
                                return Text(
                                  "Device Sounds",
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
                                  if (index == 1) {

                                  }
                                  //TODO Uncomment for build
//                                  setState(() {
//                                    _selectedSoundValue =
//                                        value.ringtones.values.toList()[index];
//                                    _selectedSoundName =
//                                        value.ringtones.keys.toList()[index];
//                                  });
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
                    ),
                  ),
                ]),
              );
            },
          );
        }),
      ),
    );
  }
}
