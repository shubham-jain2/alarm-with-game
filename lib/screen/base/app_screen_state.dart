import 'package:behend/utils/show_case_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// most basic app screen state handles the screen orientations
/// and user can build portrait design in [buildPortraitLayout]
/// and landscape design in [buildLandscapeLayout]

abstract class AppScreenState<W extends StatefulWidget>
    extends State<W> {
  /// initialising one time variables after init method.
  /// As providers variable initialed after init
  bool init = false;

  /// this boolean is used for large width screens like tablets
  bool largeScreen = false;

  /// created different layouts for mobile and tablet devices
  bool largeScreenSupported = false;

  // can be used later for different languages string
 // AppLocalizations localize;

  /// for debug purpose to check the rebuild count to optimize performance.
  int buildCount = 0;

  /// By default light i.e white background in action bar.
  /// Override this method if dark color is used
  Brightness get brightness => Brightness.light;

  bool isShowCaseUnderProcess = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  /*  localize = AppLocalizations.of(context);*/
  }

  @override
  void dispose() {
    super.dispose();
  }

  int get largeScreenWidth => 600;

  @override
  get orientation => MediaQuery.of(context).orientation;

  @override
  get screenSize => MediaQuery.of(context).size;

  void showSnackBar(Widget child,
      {SnackBarAction action, bool isHighPriority}) {
    var scaffold = Scaffold.of(context, nullOk: true);
    if (scaffold != null) {
      if (isHighPriority ?? false) scaffold.hideCurrentSnackBar();
      final bar = SnackBar(content: child, action: action);
      scaffold.showSnackBar(bar);
    }
  }

  // show case
  void startShowCase(List<GlobalKey> widgets) {
    if (!isShowCaseUnderProcess) {
      isShowCaseUnderProcess = true;
      ShowCaseUtils.showCaseAvailable(context, widgets).then((value) {
        isShowCaseUnderProcess = false;
        onShowcaseEnd(value);
      });
    }
  }

  void onShowcaseEnd(bool result) {}
}
