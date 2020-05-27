import 'package:behend/utils/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


import 'theme_dimensions.dart';

///100% — FF
///95% — F2
///90% — E6
///85% — D9
///80% — CC
///75% — BF
///70% — B3
///65% — A6
///60% — 99
///55% — 8C
///50% — 80
///45% — 73
///40% — 66
///35% — 59
///30% — 4D
///25% — 40
///20% — 33
///15% — 26
///10% — 1A
///5% — 0D
///0% — 00
/// ----------------------------- Currently using ------------------------------------
/// Text
/// NAME       SIZE   WEIGHT   SPACING  2018 NAME
/// display4   112.0  thin     0.0      headline1
/// display3   56.0   normal   0.0      headline2
/// display2   45.0   normal   0.0      headline3
/// display1   34.0   normal   0.0      headline4
/// headline   24.0   normal   0.0      headline5
/// title      20.0   medium   0.0      headline6
/// subhead    16.0   normal   0.0      subtitle1
/// body2      14.0   medium   0.0      body1
/// body1      14.0   normal   0.0      body2
/// caption    12.0   normal   0.0      caption
/// button     14.0   medium   0.0      button
/// subtitle   14.0   medium   0.0      subtitle2
/// overline   10.0   normal   0.0      overline

class ThemeHelper {
  static Widget paddingOnly(
          {paddingTop = ThemeDimension.paddingZero,
          paddingBottom = ThemeDimension.paddingZero,
          paddingLeft = ThemeDimension.paddingZero,
          paddingRight = ThemeDimension.paddingZero}) =>
      Padding(
          padding: EdgeInsets.only(
              top: paddingTop,
              bottom: paddingBottom,
              left: paddingLeft,
              right: paddingRight));

  static Widget paddingTop({double padding = ThemeDimension.paddingSmall}) =>
      Padding(padding: EdgeInsets.only(top: padding));

  static Widget paddingTopTiny() =>
      Padding(padding: EdgeInsets.only(top: ThemeDimension.paddingTiny));

  static Widget paddingLeft({double padding = ThemeDimension.paddingSmall}) =>
      Padding(padding: EdgeInsets.only(left: padding));

  static Widget paddingLeftTiny(
          {double padding = ThemeDimension.paddingTiny}) =>
      Padding(padding: EdgeInsets.only(left: padding));

  static Widget paddingRight({padding = ThemeDimension.paddingSmall}) =>
      Padding(padding: EdgeInsets.only(right: padding));

  static Widget paddingRightTiny({padding = ThemeDimension.paddingTiny}) =>
      Padding(padding: EdgeInsets.only(right: padding));

  static Widget paddingHorizontal({padding = ThemeDimension.paddingSmall}) =>
      Padding(padding: EdgeInsets.symmetric(horizontal: padding));

  static Widget paddingVertical({padding = ThemeDimension.paddingSmall}) =>
      Padding(padding: EdgeInsets.symmetric(vertical: padding));

  static Widget paddingOne({padding = ThemeDimension.paddingOne}) =>
      Padding(padding: EdgeInsets.symmetric(vertical: padding));

  ///  text style
  static TextStyle checkboxTextStyle(context, bool isSelected) =>
      Theme.of(context).textTheme.subtitle.copyWith(
          letterSpacing: 0.0,
          fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
          color: isSelected ? Color(0xff262a2e) : Color(0xff3b3d43));

  static TextStyle defaultTextFieldStyle(context) {
    return Theme.of(context)
        .textTheme
        .body1
        .copyWith(letterSpacing: 0.0, fontWeight: FontWeight.normal);
  }

  static TextStyle headlineStyle(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.headline.copyWith(
          color: color ?? Theme.of(context).textTheme.headline.color,
          fontWeight: weight,
          letterSpacing: letterSpacing);

  static TextStyle titleStyle(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double letterSpacing = 0,
          double fontSize = 20}) =>
      Theme.of(context).textTheme.title.copyWith(
          color: color ?? Theme.of(context).textTheme.title.color,
          fontWeight: weight,
          fontSize: fontSize,
          letterSpacing: letterSpacing);

  static TextStyle subHeadingStyle(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.subhead.copyWith(
          color: color ?? Theme.of(context).textTheme.subhead.color,
          fontWeight: weight,
          letterSpacing: letterSpacing);

  static TextStyle body2Style(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.w500,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.body2.copyWith(
          color: color ?? Theme.of(context).textTheme.body2.color,
          fontWeight: weight,
          letterSpacing: letterSpacing, fontSize: 14.0);

  static TextStyle body1Style(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double fontSize = 14,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.body1.copyWith(
          color: color ?? Theme.of(context).textTheme.body1.color,
          fontWeight: weight,
          fontSize: fontSize,
          letterSpacing: letterSpacing);

  static TextStyle captionStyle(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.caption.copyWith(
          color: color ?? Theme.of(context).textTheme.caption.color,
          fontWeight: weight,
          letterSpacing: letterSpacing);

  static TextStyle heading4Style(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.display1.copyWith(
          color: color ?? Theme.of(context).textTheme.display1.color,
          fontWeight: weight,
          letterSpacing: letterSpacing);

  static TextStyle buttonStyle(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.w500,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.button.copyWith(
          color: color ?? Theme.of(context).textTheme.button.color,
          fontWeight: weight,
          letterSpacing: letterSpacing);

  static TextStyle subTitleStyle(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.w500,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.subtitle.copyWith(
          color: color ?? Theme.of(context).textTheme.subhead.color,
          fontWeight: weight,
          letterSpacing: letterSpacing);

  /// Text Helper
  static Text headingText(context, String text,
          {TextStyle style,
          TextAlign textAlign = TextAlign.start,
          int maxLines}) =>
      Text(text, style: Theme.of(context).textTheme.headline);

  static Text heading1Text(context, String text,
          {TextStyle style,
          TextAlign textAlign = TextAlign.start,
          int maxLines}) =>
      Text(text, style: Theme.of(context).textTheme.display4);

  static Text heading2Text(context, String text,
          {TextStyle style,
          TextAlign textAlign = TextAlign.start,
          int maxLines}) =>
      Text(text, style: TextStyle(fontSize: 26));

  static Text heading3Text(context, String text,
          {TextStyle style,
          TextAlign textAlign = TextAlign.start,
          int maxLines}) =>
      Text(text, style: TextStyle(fontSize: 26.0, fontWeight: FontWeight.bold));

  static Text heading4Text(context, String text) =>
      Text(text, style: TextStyle(fontSize: 18.0, fontWeight: FontWeight.bold));

  static Text heading5Text(context, String text) =>
      Text(text, style: Theme.of(context).textTheme.headline);

  static Text captionText(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? captionStyle(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text overLineText(context, String text) =>
      Text(text, style: Theme.of(context).textTheme.overline);

  static Text overLineTextWithColor(context, String text, {Color color}) =>
      Text(text,
          style: Theme.of(context).textTheme.overline.copyWith(color: color));

  static Text headlineText(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? headlineStyle(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text titleText(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? titleStyle(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static void openBottomSheet(BuildContext context, Widget widget,
      {String text, String widgetType}) {
    showModalBottomSheet(
        isScrollControlled: true,
        context: context,
        builder: (BuildContext builder) {
          return StatefulBuilder(builder: (context, state) {
            return Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(ThemeDimension.borderRadius16),
                      topRight:
                          Radius.circular(ThemeDimension.borderRadius16))),
              child: Column(
                children: <Widget>[
                  paddingTop(padding: ThemeDimension.paddingVeryLarge60),
                  Container(
                    alignment: AlignmentDirectional.centerEnd,
                    padding:
                        EdgeInsets.only(right: ThemeDimension.paddingSmallX),
                    child: Material(
                      child: InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: ThemeHelper.titleText(
                              context, text,
                              style: titleStyle(context,
                                  color: Theme.of(context).accentColor,
                                  fontSize: 20)),
                        ),
                      ),
                    ),
                  ),
//                  paddingTop(padding: ThemeDimension.paddingMediumX),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisSize: MainAxisSize.max,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Container(
                            alignment: Alignment.center,
                            child: widget ?? Container()),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: ThemeDimension.paddingSmall10,
                  )
                ],
              ),
            );
          });
        }).whenComplete(() {});
  }

  static Text subHeadlineText(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? subHeadingStyle(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text body2Text(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? body2Style(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text body1Text(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? body1Style(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text body1TextWithColor(BuildContext context, String text,
      {TextStyle style,
      TextAlign textAlign = TextAlign.start,
      int maxLines,
      Color color = kColorBlack}) {
    return Text(text,
        style: style ?? body1Style(context, color: color),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text buttonText(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? buttonStyle(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static Text subtitleText(BuildContext context, String text,
      {TextStyle style, TextAlign textAlign = TextAlign.start, int maxLines}) {
    return Text(text,
        style: style ?? subTitleStyle(context),
        textAlign: textAlign,
        maxLines: maxLines);
  }

  static TextStyle captionStyleWithUnderLine(BuildContext context,
          {Color color,
          FontWeight weight: FontWeight.normal,
          double letterSpacing = 0}) =>
      Theme.of(context).textTheme.caption.copyWith(
          color: color ?? Theme.of(context).textTheme.caption.color,
          fontWeight: weight,
          letterSpacing: letterSpacing,
          decoration: TextDecoration.underline,
          decorationColor: kColorPrimary,
          decorationStyle: TextDecorationStyle.solid);

  /// icons
  static Icon primaryColorIcon(context, IconData data) =>
      Icon(data, color: Theme.of(context).primaryColor);

  /// App bar

  static Text appBarTitle(context, String title) =>
      ThemeHelper.subHeadlineText(context, (title ?? ""));

  static Widget appBarTitleSubtitle(context, String title, String subtitle) =>
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          ThemeHelper.titleText(context, title),
          ThemeHelper.subtitleText(context, subtitle)
        ],
      );

  static Widget appBarLogo(context, String logo) =>
      Image.asset(logo, height: ThemeDimension.appBarLogoHeight);

  /// App bar

  static AppBar defaultAppBar(BuildContext context,
          {Widget title,
          List<Widget> actions,
          Color backgroundColor = kColorPrimary,
          bool centerTitle = false,
          Widget leading,
          bool roundedCorner = true,
          double elevation = ThemeDimension.appBarElevation,
          Widget bottom}) =>
      AppBar(
        leading: leading,
        brightness: Brightness.light,
        textTheme: Theme.of(context).textTheme,
        title: title,
        backgroundColor: backgroundColor,
        elevation: elevation,
        actions: actions,
        centerTitle: centerTitle,
        bottom: bottom,
        shape: roundedCorner
            ? RoundedRectangleBorder(
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(25),
                ),
              )
            : null,
        automaticallyImplyLeading: true,
        //Shadow gone
      );

  static AppBar appBarWithTitle(BuildContext context,
          {String title = "",
          List<Widget> actions,
          Color backgroundColor = kColorPrimary,
          bool centerTitle,
          Widget leading,
          double elevation,
          Widget bottom}) =>
      defaultAppBar(context,
          title: appBarTitle(context, title),
          backgroundColor: backgroundColor,
          leading: leading,
          elevation: elevation,
          actions: actions,
          centerTitle: centerTitle,
          bottom: bottom);

  // AppBar with  logo
  static AppBar appBarWithLogo(BuildContext context,
          {String logo,
          List<Widget> actions,
          Color backgroundColor = kColorPrimary,
          bool centerTitle,
          Widget leading,
          double elevation,
          Widget bottom}) =>
      defaultAppBar(context,
          title: appBarLogo(context, logo),
          backgroundColor: backgroundColor,
          leading: leading,
          elevation: elevation,
          actions: actions,
          centerTitle: centerTitle,
          bottom: bottom);

//
  /// app bar action / icon
  static Widget getAppbarAction(Widget icon, VoidCallback callback,
          {String tooltip = ""}) =>
      Container(
        height: 40,
        width: 40,
        alignment: Alignment.center,
        margin:
            EdgeInsets.symmetric(horizontal: ThemeDimension.paddingVerySmall),
        child: Tooltip(
          decoration: BoxDecoration(color: Colors.white),
          message: tooltip,
          child: InkWell(
            borderRadius: BorderRadius.circular(100),
            onTap: () => callback(),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: icon,
            ),
          ),
        ),
      );

  /// Radio with titles
  static Widget radioButtonWithWidget(Widget radio, Widget widget) =>
      Row(children: [radio, ThemeHelper.paddingLeft(), widget]);

  static Widget radioButtonWithWidgetOnRightSide(Widget radio, Widget widget) =>
      Row(children: [
        Expanded(child: widget),
        ThemeHelper.paddingLeft(),
        radio
      ]);

  static Widget radioButtonWithTitle(context, Widget radio, String title,
          {Color titleColor}) =>
      Row(children: [
        radio,
        ThemeHelper.paddingLeft(),
        ThemeHelper.subtitleText(context, title,
            style: subTitleStyle(context).copyWith(color: titleColor))
      ]);

  /// checkbox with titles
  static Widget checkboxWithWidget(Widget radio, Widget widget) =>
      Row(children: [radio, ThemeHelper.paddingLeft(), widget]);

  /// box shadows....

  static BoxDecoration customBoxDecoration(BuildContext context,
          {Color color = kColorWhite, double borderRadius = 16}) =>
      BoxDecoration(
          color: color,
          borderRadius: BorderRadius.all(Radius.circular(borderRadius)));

  static BoxDecoration defaultBoxShadow() =>
      BoxDecoration(color: Colors.white, boxShadow: [
        BoxShadow(
            color: Color(0x0e000000),
            offset: Offset(0, 2),
            blurRadius: 2,
            spreadRadius: 0)
      ]);

  /// input containers and fields
  static Widget inputContainer(Widget child,
          {padding = const EdgeInsets.symmetric(
              horizontal: ThemeDimension.paddingMedium, vertical: 6)}) =>
      Container(
        padding: padding,
        child: child,
        decoration: BoxDecoration(
            borderRadius:
                BorderRadius.circular(ThemeDimension.borderRadiusSmall),
            border: Border.all(width: 1)),
      );

  static InputDecoration textFieldInputDecoration(
      BuildContext context, String hintText,
      {String editTextValue = "",
      VoidCallback onCancelClick,
      bool hasFocus = false}) {
    print(editTextValue);
    return InputDecoration(
      hintStyle: TextStyle(color: kColorBlack),
      suffix: InkWell(
          onTap: onCancelClick,
          child: Icon(
            Icons.cancel,
            color: hasFocus
                ? (editTextValue != null && editTextValue.isNotEmpty)
                    ? kColorGrey
                    : Colors.transparent
                : Colors.transparent,
          )),
      labelText: hintText ?? "",
      labelStyle: TextStyle(color: kColorBlack),
    );
  }

  static TextStyle textFormFieldStyle(BuildContext context,
          {FontWeight weight = FontWeight.w500, Color color = kColorBlack}) =>
      body1Style(context, weight: weight, color: kColorBlack);

  static Widget inputDropdown(
          hint, value, List<DropdownMenuItem> items, onChanged) =>
      InputDecorator(
        decoration: defaultInputDecorationDropdown((value != null) ? hint : ""),
        child: DropdownButton(
          isExpanded: true,
          isDense: true,
          value: value,
          underline: Container(),
          items: items,
          onChanged: onChanged,
          hint: Text(hint),
        ),
      );

  static Decoration getDefaultGreyBorderDecoration() {
    return new BoxDecoration(
        color: Color(0xffffffff),
        border: Border.all(color: Color(0x59484460), width: 1),
        borderRadius: BorderRadius.circular(3));
  }

  static Decoration getDefaultDecoration(
      {Color backgroundColor, Color borderColor}) {
    return new BoxDecoration(
        color: backgroundColor,
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(10));
  }

  static Decoration getBorderDecorationWithColor(
      var solidColor, var borderColor,
      {double borderRadius: 3}) {
    return new BoxDecoration(
        color: solidColor,
        border: Border.all(color: borderColor, width: 1),
        borderRadius: BorderRadius.circular(borderRadius));
  }

  static Decoration getBorderDecoration(var solidColor, var borderColor,
      double borderWidth, double cornerRadius) {
    return new BoxDecoration(
        color: solidColor,
        border: Border.all(color: borderColor, width: borderWidth),
        borderRadius: BorderRadius.circular(cornerRadius));
  }

  static Decoration getBorderDecorationWithDropDown() {
    return new BoxDecoration(
        border: Border.all(color: Color(0x51000000)),
        borderRadius: BorderRadius.circular(10.0));
  }

  static InputDecoration defaultInputDecorationDropdown(String label) =>
      InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      );

  static InputDecoration defaultInputDecoration(String label) =>
      InputDecoration(
        hintText: label,
        labelText: label,
        border: OutlineInputBorder(),
        focusedBorder: OutlineInputBorder(),
      );

  /// Icons...........
  ///
  static Widget defaultPlaceHolderIcon(BuildContext context,
          {double radius = ThemeDimension.avatarRadiusDefault}) =>
      CircleAvatar(
        child: Icon(
          Icons.account_balance,
          size: ThemeDimension.avatarRadiusDefault * 2,
          color: Colors.black87,
        ),
        radius: radius,
        backgroundColor: Colors.white,
      );

  static Widget defaultPlaceHolderAvatar(BuildContext context,
          {double radius = ThemeDimension.avatarRadiusDefault,
          String initial}) =>
      CircleAvatar(
        child: Text(initial.toUpperCase(),
            style: Theme.of(context).primaryTextTheme.button),
        radius: radius,
        backgroundColor: Colors.black54,
      );

  static Widget drawerMenuItems(
          BuildContext context, String text, VoidCallback onTap) =>
      ListTile(title: ThemeHelper.subtitleText(context, text), onTap: onTap);

  ///bottom sheets
  static RoundedRectangleBorder getDefaultBottomSheetShape() {
    return RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft:
                Radius.circular(ThemeDimension.defaultBottomSheetBorderRadius),
            topRight: Radius.circular(
                ThemeDimension.defaultBottomSheetBorderRadius)));
  }

  static TextStyle buttonTextStyle(BuildContext context, Color color) =>
      Theme.of(context)
          .textTheme
          .button
          .copyWith(color: color ?? kColorPrimary);

  static Divider dividerWidget(
          {double height = 1,
          double thickness = 1,
          Color color = kColorGrey}) =>
      Divider(
        height: height,
        thickness: thickness,
        color: color,
      );

  static Widget underLineWidget(
      {double width = 118, double height = 1, Color color = kColorBlack}) {
    return Container(
      width: width,
      height: height,
      color: color,
    );
  }

  /// by default raised button with primary color
  static Widget defaultRaisedButton(
          BuildContext context, String text, VoidCallback onPressed,
          {Color color,
          bool isBorderSide = false,
          EdgeInsets padding = const EdgeInsets.symmetric(
              horizontal: ThemeDimension.paddingLarge,
              vertical: ThemeDimension.paddingSmall),
          RoundedRectangleBorder shape,
          double elevation = ThemeDimension.buttonDefaultElevation,
          TextStyle textStyle,
          double minWidth: 0}) =>
      ButtonTheme(
        minWidth: minWidth,
        child: RaisedButton(
          onPressed: onPressed,
          child: Padding(
            padding: padding,
            child: Text(
              text,
              style: textStyle ??
                  Theme.of(context)
                      .textTheme
                      .button
                      .copyWith(color: Colors.white),
            ),
          ),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(
                Radius.circular(ThemeDimension.buttonBorderRadius25),
              ),
              side: isBorderSide
                  ? BorderSide(width: 1, color: kColorPrimary)
                  : BorderSide.none),
          color: color ?? Theme.of(context).accentColor,
          elevation: elevation,
        ),
      );

  static Widget buttonWidget(BuildContext context, VoidCallback onPressed) {
    return Container(
      padding: EdgeInsets.only(right: ThemeDimension.paddingMedium),
      alignment: Alignment.centerRight,
      child: FlatButton(
        padding: EdgeInsets.symmetric(horizontal: 40),
        color: kColorOrange,
        onPressed: onPressed,
        child: Text(
          'Next',
          style: TextStyle(color: kColorWhite),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: new BorderRadius.circular(20.0),
        ),
      ),
    );
  }

  /// Card Widget
  static Widget getCardWidget(BuildContext context, Widget content,
          {margin: EdgeInsets,
          double cardBorderRadius = ThemeDimension.defaultCardCornerRadius}) =>
      Container(
        margin: margin,
        child: Card(
          elevation: 3.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(cardBorderRadius),
          ),
          child: content,
        ),
      );

  static Widget getCurvedButtonWidget(BuildContext context,
          {String text = ""}) =>
      InkWell(
        child: Container(
          padding: EdgeInsets.symmetric(
              horizontal: ThemeDimension.paddingVerySmallX,
              vertical: ThemeDimension.paddingTiny),
          decoration: BoxDecoration(
              color: kColorGrey,
              shape: BoxShape.rectangle,
              borderRadius: BorderRadius.all(
                  Radius.circular(ThemeDimension.borderRadiusMedium)),
              border: Border()),
          child: ThemeHelper.captionText(context, text,
              style: ThemeHelper.captionStyle(context, color: kColorWhite)),
        ),
      );

  static Widget getCurvedButtonWithColorWidget(BuildContext context,
          {String text = "", Color color}) =>
      Container(
        padding: EdgeInsets.symmetric(
            horizontal: ThemeDimension.paddingVerySmall,
            vertical: ThemeDimension.paddingTiny),
        decoration: BoxDecoration(
            color: color ?? Theme.of(context).accentColor,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.all(
                Radius.circular(ThemeDimension.borderRadiusLarge25)),
            border: Border()),
        child: Padding(
          padding: const EdgeInsets.symmetric(
              horizontal: ThemeDimension.paddingVerySmallX,
              vertical: ThemeDimension.paddingTiny),
          child: ThemeHelper.body1Text(context, text,
              style: ThemeHelper.captionStyle(context, color: kColorWhite)),
        ),
      );

  static TextStyle textFormFieldStyleColorFF89(BuildContext context) {
    return Theme.of(context)
        .textTheme
        .caption
        .copyWith(fontWeight: FontWeight.normal, color: Colors.black87);
  }

  static OutlineInputBorder textFormFieldBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.all(
            Radius.circular(ThemeDimension.textFieldBorderRadius)),
        borderSide: BorderSide(color: Colors.grey.shade700, width: 1));
  }

  static Widget textWithLoaderHorizontal(String text) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(text),
          SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2)),
        ],
      );

  static Widget horizontalLoaderWithText(BuildContext context, String text) =>
      Row(
        children: <Widget>[
          Expanded(
              child: Text(text,
                  style: Theme.of(context).primaryTextTheme.subhead)),
          paddingHorizontal(),
          CircularProgressIndicator()
        ],
      );

  static BoxDecoration bottomSheetStyleBlue() {
    return BoxDecoration(
        borderRadius: new BorderRadius.only(
            topLeft: const Radius.circular(20.0),
            topRight: const Radius.circular(20.0)),
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF3046B2), Color(0xFF213282)]));
  }

  static BoxDecoration bottomSheetStyleWhite() {
    return BoxDecoration(
        borderRadius: new BorderRadius.only(
            topLeft: const Radius.circular(20.0),
            topRight: const Radius.circular(20.0)),
        gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFFFFFFF), Color(0xFFFFFFFF)]));
  }

  static Future showBottomSheetWidget(BuildContext context, Widget widget,
      {Color color = kColorWhite}) async {
    return await showModalBottomSheet(
        isScrollControlled: true,
        backgroundColor: color,
        context: context,
        builder: (BuildContext context) {
          return Wrap(
            children: <Widget>[widget ?? Container()],
          );
        });
  }
}
