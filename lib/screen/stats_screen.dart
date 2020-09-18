import 'dart:math';

import 'package:behend/get_app_bar.dart';
import 'package:behend/provider/setting_provider.dart';
import 'package:behend/provider/stats_provider.dart';
import 'package:behend/screen/home_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

final allMonths = [
  "Enero",
  "Febrero",
  "Marzo",
  "Abril",
  "Mayo",
  "Junio",
  "Julio",
  "Agosto",
  "Septiembre",
  "Octubre",
  "Noviembre",
  "Diciembre"
];

final weekInitals = ["L", "M", "M", "J", "V", "S", "D"];

class StatsScreen extends StatefulWidget {
  @override
  _StatsScreenState createState() => _StatsScreenState();
}

class _StatsScreenState extends State<StatsScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (BuildContext context, StatsProvider value, Widget child) {
        if (value.currentWeekDate == null) {
          value.changeWeekToPrevious(false, needNotify: false);
        }
        value.notifyFormNow = true;

        return Consumer<SettingProvider>(
          builder: (BuildContext context, SettingProvider settingProvider,
              Widget child) {
            return Scaffold(
              backgroundColor: Colors.transparent,
              body: Column(
                children: <Widget>[
                  getAppBarWidget(context, Image.asset(AppImages.logo)),
                  Expanded(
                    child: getFadingEdgeParent(
                        ListView(
                          padding: const EdgeInsets.only(top: 0.0),
                          children: <Widget>[
                            _getCrown(context, value),
                            SizedBox(
                              height: 10.0,
                            ),
                            _getGraph(context, value)
                          ],
                        ),
                        context),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _getCrown(BuildContext context, StatsProvider provider) {
    return Container(
        decoration: BoxDecoration(
          // boxShadow: [
          //   BoxShadow(
          //     color: AppColor.appDisable2Color.withOpacity(0.3),
          //     blurRadius: 5.0,
          //   ),
          // ],
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.22),
              spreadRadius: -6,
              blurRadius: 16,
              offset: Offset(0, 5),
            ),
          ],
        ),
        height: MediaQuery.of(context).size.height * 0.2,
        // padding: EdgeInsets.only(left: 20.0, right: 20.0),
        margin: EdgeInsets.only(left: 20.0, right: 20.0),
        child: Card(
          // elevation: 10.0,
          elevation: 0.0,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          child: Padding(
            padding: const EdgeInsets.only(left: 20.0, right: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                CircularPercentIndicator(
                  radius: 100,
                  backgroundColor: AppColor.primaryColor.withOpacity(0.4),
                  progressColor: AppColor.primaryColor,
                  percent: (DateTime.now().weekday) / 7,
                  //provider.getcrowns() / 100,
                  lineWidth: 8.0,
                  center: Image.asset(AppImages.crown),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.only(left: 10.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Text(
                          "${provider.crowns} Coronas",
                          style: AppFont.getCircular18Style(),
                        ),
                        Text(
                          "Despierta a tiempo todos los dias de la semana para ganar coronas!!",
                          style: AppFont.getRoboto14Style(
                              color: AppColor.appGreyColor),
                        )
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ));
  }

  Widget _getGraph(BuildContext context, StatsProvider provider) {
    var _height = max(MediaQuery.of(context).size.height * 0.5, 366.0);
    _height = min(_height, 450.0);
    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.only(left: 20, right: 20.0, bottom: 10.0),
        padding: EdgeInsets.only(bottom: 10.0),
        height: _height,
        decoration: BoxDecoration(boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.12),
            spreadRadius: -6,
            blurRadius: 16,
            offset: Offset(0, 15),
          ),
        ]),
        child: Card(
          // elevation: 8.0,
          elevation: 0.0,
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(15.0))),
          child: Padding(
            padding: EdgeInsets.all(10.0),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    IconButton(
                      icon: Icon(
                        Icons.arrow_back_ios,
                        color: AppColor.appGreyColor,
                      ),
                      onPressed: () => provider.changeWeekToPrevious(true),
                    ),
                    Text(
                      allMonths[provider.now.month - 1],
                      style: AppFont.getCircular18Style(),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: AppColor.appGreyColor,
                      ),
                      onPressed: () => provider.changeWeekToPrevious(false),
                    )
                  ],
                ),
                SizedBox(
                  height: 10.0,
                ),
                Container(
                  alignment: Alignment.centerRight,
                  padding: EdgeInsets.only(left: 33),
                  width: MediaQuery.of(context).size.width * 0.67,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: weekInitals
                        .map((e) => Text(
                              e,
                              style: AppFont.getRoboto12Style(
                                  color: AppColor.appGreyColor),
                            ))
                        .toList(),
                  ),
                ),
                SizedBox(
                  height: 10.0,
                ),
                Expanded(child: BarChartSample1(provider)),
                SizedBox(
                  height: 10.0,
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: <Widget>[
                      Text(
                        "Racha",
                        style: AppFont.getCircular18Style(),
                      ),
                      Text(
                        "Despierta temprano todos los días \n para no perder tu racha!!",
                        style: AppFont.getRoboto14Style(
                            color: AppColor.appGreyColor),
                        textAlign: TextAlign.center,
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BarChartSample1 extends StatelessWidget {
  final Color barBackgroundColor = AppColor.primaryColor.withOpacity(0.2);
  final Duration animDuration = const Duration(milliseconds: 250);
  final StatsProvider provider;

  BarChartSample1(this.provider);

  @override
  Widget build(BuildContext context) {
    return BarChart(
      mainBarData(),
      swapAnimationDuration: animDuration,
    );
  }

  BarChartGroupData makeGroupData(DateTime x, double y) {
    return BarChartGroupData(
      x: x.day,
      barRods: [
        BarChartRodData(
          y: provider.now.month == x.month ? y : 0.0,
          color: AppColor.primaryColor,
          width: 16,
          backDrawRodData: BackgroundBarChartRodData(
            y: max(getValue(provider.dateWiseCrown.reduce(max)), 5).toDouble(),
            show: true,
            color: provider.now.month == x.month
                ? barBackgroundColor
                : AppColor.appDisableColor,
          ),
        ),
      ],
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(7, (i) {
        return makeGroupData(
            provider.currentWeekDate[i], provider.dateWiseCrown[i].toDouble());
      });

  BarChartData mainBarData() {
    return BarChartData(
      titlesData: FlTitlesData(
        show: true,
        leftTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          interval: max(getValue(provider.dateWiseCrown.reduce(max)), 5) / 5,
          getTitles: (double value) {
            if (value == 0.0) {
              return "";
            }

            return value.ceil().toString();
          },
        ),
        bottomTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          getTitles: (double value) {
            final index = value.toInt();
            return '${provider.currentWeekDate[index].day}'.padLeft(2, "0");
          },
        ),
        topTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          getTitles: (double value) {
//            final index = value.toInt();
            return "${provider.crowns}";
          },
        ),
      ),
      borderData: FlBorderData(
        show: false,
      ),
      barGroups: showingGroups(),
    );
  }

  bool detectEmpty(StatsProvider provider) {
    bool items = true;
    provider.dateWiseCrown.forEach((element) {
      if (element != 0) {
        items = false;
      }
    });
    return items;
  }

  int getValue(int item) {
    if (item % 5 == 0 || item < 5) {
      return item;
    }
    return (item + (5 - (item % 5).toInt()));
  }
}
