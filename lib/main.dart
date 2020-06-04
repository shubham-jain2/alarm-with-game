import 'dart:isolate';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/entity/stats_provider.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/game_selector_screen.dart';
import 'package:behend/screen/games/easy_sort.dart';
import 'package:behend/screen/games/known_color.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final int helloAlarmID = 0;
  await AndroidAlarmManager.initialize();

  SharedPreferences.getInstance().then((value) {
    AppPreferenceUtil(pref: value);
    runApp(MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => SettingProvider(),),
          ChangeNotifierProvider(create: (_) => AlarmProvider(),),
          ChangeNotifierProvider(create: (_) => StatsProvider(),)

        ],

        child: MyApp()));
  });
 // await AndroidAlarmManager.periodic(const Duration(minutes: 1), helloAlarmID, printHello, wakeup: true);

}

void printHello() {
  final DateTime now = DateTime.now();
  final int isolateId = Isolate.current.hashCode;
 //MyApp.openController();
  print("[$now] Hello, world! isolate=${isolateId} function='$printHello'");
  MyApp.openController();

}
class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  static BuildContext c;


  @override
  Widget build(BuildContext context) {
    c = context;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          // This is the theme of your application.
          //
          // Try running your application with "flutter run". You'll see the
          // application has a blue toolbar. Then, without quitting the app, try
          // changing the primarySwatch below to Colors.green and then invoke
          // "hot reload" (press "r" in the console where you ran "flutter run",
          // or simply save your changes to "hot reload" in a Flutter IDE).
          // Notice that the counter didn't reset back to zero; the application
          // is not restarted.
          primarySwatch: Colors.blue,
          // This makes the visual density adapt to the platform that you run
          // the app on. For desktop platforms, the controls will be smaller and
          // closer together (more dense) than on mobile platforms.
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: HomeScreen(),
      ),
    );
  }

  static void openController() {
    Navigator.push(
      c,
      MaterialPageRoute(builder: (context) => GameSelectorScreen()),
    );
  }
}


