import 'dart:io';
import 'dart:isolate';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/provider/stats_provider.dart';
import 'package:behend/game_helper.dart';
import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/game/known_color_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/screen/alarm_appear_screen.dart';
import 'package:behend/screen/alarm_end_screen.dart';
import 'package:behend/screen/game_selector_screen.dart';
import 'package:behend/screen/games/easy_sort.dart';
import 'package:behend/screen/games/known_color.dart';
import 'package:behend/screen/games/search_path_screen.dart';
import 'package:behend/screen/games/smiles_for_miles.dart';
import 'package:behend/screen/privacy_policy_screen.dart';
import 'package:behend/screen/tool_tips.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:firebase_admob/firebase_admob.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:showcaseview/showcase_widget.dart';

import 'screen/home_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AndroidAlarmManager.initialize();
  FirebaseAdMob.instance
      .initialize(appId: "ca-app-pub-3940256099942544~3347511713");
  SharedPreferences.getInstance().then((value) {
    AppPreferenceUtil(pref: value);
    runApp(MultiProvider(providers: [
      ChangeNotifierProvider(
        create: (_) => AlarmManager(),
      ),
      ChangeNotifierProvider(
        create: (_) => SettingProvider(),
      ),
      ChangeNotifierProvider(
        create: (_) => AlarmProvider.full(),
      ),
      ChangeNotifierProvider(
        create: (_) => StatsProvider(),
      )
    ], child: MyApp(),
     ));
  });
}

//Entry point for alarm to be opened in a new activity when triggered
@pragma('vm:entry-point')
Future<void> alarm() async {
  print("launching alarm entry point____----___");
  WidgetsFlutterBinding.ensureInitialized();
  await AndroidAlarmManager.initialize();

  SharedPreferences.getInstance().then((value) {
    AppPreferenceUtil(pref: value);
    runApp(MultiProvider(providers: [
      ChangeNotifierProvider(
        create: (_) => AlarmManager(),
      ),
      ChangeNotifierProvider(
        create: (_) => AlarmProvider.minimal(),
      )
    ], child: MyApp2()));
  });
}

class MyApp2 extends StatefulWidget {
  @override
  _MyApp2State createState() => _MyApp2State();
}

class _MyApp2State extends State<MyApp2> {
  @override
  void initState() {
    Provider.of<AlarmManager>(context, listen: false).init(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
      child: MaterialApp(
        title: 'Behend Despertador',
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
          primarySwatch: Colors.teal,
          // This makes the visual density adapt to the platform that you run
          // the app on. For desktop platforms, the controls will be smaller and
          // closer together (more dense) than on mobile platforms.
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: Consumer<AlarmManager>(
          builder: (context, provider, child) {
            return AlarmAppearScreen(provider.currentAlarmId);
          },
        ),
      ),
    );
  }
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    // uncomment this and open this function
    //updateScoreCard();
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
      ),
      child: MaterialApp(
        title: 'Behend Despertador',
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
        //home: exampleToolTips(),
        home: HomeScreen(),
      ),
    );
  }
}
