import 'dart:async';

import 'package:android_alarm_manager/android_alarm_manager.dart';
import 'package:behend/provider/alarm_manager.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/provider/stats_provider.dart';
import 'package:behend/screen/alarm_appear_screen.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/screen/intro.dart';
// import 'package:behend/switch_example.dart';
import 'package:behend/utils/app_preference_util.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_analytics/observer.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_statusbarcolor/flutter_statusbarcolor.dart';
import 'package:provider/provider.dart';
import 'package:sentry/io_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

const SENTRY_DSN =
    "https://387d68053a474dd0a8cffb1b90128131@o415550.ingest.sentry.io/5341699";
final SentryClient _sentry = new SentryClient(dsn: SENTRY_DSN);

Future<void> main() async {
  // This captures errors reported by the Flutter framework.
  FlutterError.onError = (FlutterErrorDetails details) async {
    if (isInDebugMode) {
      // In development mode simply print to console.
      FlutterError.dumpErrorToConsole(details);
    } else {
      // In production mode report to the application zone to report to
      // Sentry.
      Zone.current.handleUncaughtError(details.exception, details.stack);
    }
  };
  // This creates a [Zone] that contains the Flutter application and stablishes
  // an error handler that captures errors and reports them.
  //
  // Using a zone makes sure that as many errors as possible are captured,
  // including those thrown from [Timer]s, microtasks, I/O, and those forwarded
  // from the `FlutterError` handler.
  //
  // More about zones:
  //
  // - https://api.dartlang.org/stable/1.24.2/dart-async/Zone-class.html
  // - https://www.dartlang.org/articles/libraries/zones
  runZonedGuarded<Future<Null>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setSystemUIOverlayStyle(
        SystemUiOverlayStyle(statusBarIconBrightness: Brightness.dark));
    await AndroidAlarmManager.initialize();
    SharedPreferences.getInstance().then((value) {
      AppPreferenceUtil(pref: value);
      runApp(MultiProvider(
        providers: [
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
        ],
        child: MyApp(),
      ));
    });
  }, (error, stackTrace) async {
    print('Error====$error');
    print('Stack trace====$stackTrace');
    await _reportError(error, stackTrace);
  });
}

//Entry point for alarm to be opened in a new activity when triggered
@pragma('vm:entry-point')
Future<void> alarm() async {
  print("launching alarm entry point____----___");
  // This captures errors reported by the Flutter framework.
  FlutterError.onError = (FlutterErrorDetails details) async {
    if (isInDebugMode) {
      // In development mode simply print to console.
      FlutterError.dumpErrorToConsole(details);
    } else {
      // In production mode report to the application zone to report to
      // Sentry.
      Zone.current.handleUncaughtError(details.exception, details.stack);
    }
  };
  // This creates a [Zone] that contains the Flutter application and stablishes
  // an error handler that captures errors and reports them.
  //
  // Using a zone makes sure that as many errors as possible are captured,
  // including those thrown from [Timer]s, microtasks, I/O, and those forwarded
  // from the `FlutterError` handler.
  //
  // More about zones:
  //
  // - https://api.dartlang.org/stable/1.24.2/dart-async/Zone-class.html
  // - https://www.dartlang.org/articles/libraries/zones
  WidgetsFlutterBinding.ensureInitialized();
  await AndroidAlarmManager.initialize();
//  FirebaseAdMob.instance.initialize(appId: FirebaseAdMob.testAppId);
  runZonedGuarded<Future<Null>>(() async {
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
  }, (error, stackTrace) async {
    print('Error====$error');
    print('Stack trace====$stackTrace');
    await _reportError(error, stackTrace);
  });
}

/// Whether the VM is running in debug mode.
///
/// This is useful to decide whether a report should be sent to sentry. Usually
/// reports from dev mode are not very useful, as these happen on developers'
/// workspaces rather than on users' devices in production.
bool get isInDebugMode {
  bool inDebugMode = false;
  assert(inDebugMode = true);
  return inDebugMode;
}

/// Reports [error] along with its [stackTrace] to Sentry.io.
Future<Null> _reportError(dynamic error, dynamic stackTrace) async {
  print('Caught error: $error');

  // Errors thrown in development mode are unlikely to be interesting. You can
  // check if you are running in dev mode using an assertion and omit sending
  // the report.
  if (isInDebugMode) {
    print(stackTrace);
    print('In dev mode. Not sending report to Sentry.io.');
    return;
  }

  print('Reporting to Sentry.io...');

  final SentryResponse response = await _sentry.captureException(
    exception: error,
    stackTrace: stackTrace,
  );

  if (response.isSuccessful) {
    print('Success! Event ID: ${response.eventId}');
  } else {
    print('Failed to report to Sentry.io: ${response.error}');
  }
}

class MyApp2 extends StatefulWidget {
  @override
  _MyApp2State createState() => _MyApp2State();
}

class _MyApp2State extends State<MyApp2> {
  @override
  void initState() {
    FlutterStatusbarcolor.setStatusBarWhiteForeground(true);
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
  static final FirebaseAnalytics analytics = FirebaseAnalytics();
  static final FirebaseAnalyticsObserver observer =
      FirebaseAnalyticsObserver(analytics: analytics);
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
        //home: EasySortScreen(),
//        home: SwitchExample(),
        // home: HomeScreen(), --
        home: Intro(),
        navigatorObservers: <NavigatorObserver>[observer],
      ),
    );
  }
}
