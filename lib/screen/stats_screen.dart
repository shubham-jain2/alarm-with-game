import 'package:behend/entity/stats_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

class StatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (BuildContext context, StatsProvider value, Widget child) {
        return Column(
          children: <Widget>[
            _getCrown(context, value),
            SizedBox(
              height: 10.0,
            ),
            _getGraph(context, value)
          ],
        );


      },
    );
  }

  Widget _getCrown(BuildContext context, StatsProvider provider) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.2,
      padding: EdgeInsets.only(left: 20.0, right: 20.0),
      child: Card(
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
                percent: provider.getcrowns() / 100,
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
                        "${provider.getcrowns().toInt()} Crowns",
                        style: AppFont.getCircular18Style(),
                      ),
                      Text(
                        "Wake up on time everyday of the week to earn crowns!!",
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
      )
      );
  }

  Widget _getGraph(BuildContext context, StatsProvider provider) {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.only(left: 20, right: 20.0),
        width: MediaQuery.of(context).size.height * 0.7,
        height: MediaQuery.of(context).size.height * 0.5,
        child: Card(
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
                      icon: Icon(Icons.arrow_back_ios),
                      onPressed: () {},
                    ),
                    GestureDetector(
                      onTap: () {},
                      child: Text(
                        "May",
                        style: AppFont.getCircular18Style(),
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_forward_ios),
                      onPressed: () {},
                    )
                  ],
                ),
                SizedBox(
                  height: 20.0,
                ),
                Expanded(child: BarChartSample1()),
                SizedBox(
                  height: 10.0,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "${provider.getcrowns().toInt()} Crowns",
                      style: AppFont.getCircular18Style(),
                    ),
                    Text(
                      "Wake up on time everyday of the week to earn crowns!!",
                      style: AppFont.getRoboto14Style(
                          color: AppColor.appGreyColor),
                      textAlign: TextAlign.center,
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BarChartSample1 extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => BarChartSample1State();
}

class BarChartSample1State extends State<BarChartSample1> {
  final Color barBackgroundColor = AppColor.primaryColor.withOpacity(0.2);
  final Duration animDuration = const Duration(milliseconds: 250);

  int touchedIndex;

  @override
  Widget build(BuildContext context) {
    return BarChart(
      mainBarData(),
      swapAnimationDuration: animDuration,
    );
  }

  BarChartGroupData makeGroupData(
    int x,
    double y, {
    bool isTouched = false,
    Color barColor = AppColor.primaryColor,
    double width = 20,
    List<int> showTooltips = const [],
  }) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          y: isTouched ? y + 1 : y,
          color: barColor,
          width: width,
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            y: 5,
            color: barBackgroundColor,
          ),
        ),
      ],
      showingTooltipIndicators: showTooltips,
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(7, (i) {
        switch (i) {
          case 0:
            return makeGroupData(0, 2, isTouched: i == touchedIndex);
          case 1:
            return makeGroupData(1, 4, isTouched: i == touchedIndex);
          case 2:
            return makeGroupData(2, 3, isTouched: i == touchedIndex);
          case 3:
            return makeGroupData(3, 5, isTouched: i == touchedIndex);
          case 4:
            return makeGroupData(4, 4, isTouched: i == touchedIndex);
          case 5:
            return makeGroupData(5, 5, isTouched: i == touchedIndex);
          case 6:
            return makeGroupData(6, 3, isTouched: i == touchedIndex);
          default:
            return null;
        }
      });

  BarChartData mainBarData() {
    return BarChartData(
      maxY: 5,
//      barTouchData: BarTouchData(
//        touchTooltipData: BarTouchTooltipData(
//            tooltipBgColor: Colors.blueGrey,
//            getTooltipItem: (group, groupIndex, rod, rodIndex) {
//              String weekDay;
//              switch (group.x.toInt()) {
//                case 0:
//                  weekDay = 'Monday';
//                  break;
//                case 1:
//                  weekDay = 'Tuesday';
//                  break;
//                case 2:
//                  weekDay = 'Wednesday';
//                  break;
//                case 3:
//                  weekDay = 'Thursday';
//                  break;
//                case 4:
//                  weekDay = 'Friday';
//                  break;
//                case 5:
//                  weekDay = 'Saturday';
//                  break;
//                case 6:
//                  weekDay = 'Sunday';
//                  break;
//              }
//              return BarTooltipItem(
//                  weekDay + '\n' + (rod.y - 1).toString(), TextStyle(color: Colors.yellow));
//            }),
//        touchCallback: (barTouchResponse) {
////          setState(() {
////            if (barTouchResponse.spot != null &&
////                barTouchResponse.touchInput is! FlPanEnd &&
////                barTouchResponse.touchInput is! FlLongPressEnd) {
////              touchedIndex = barTouchResponse.spot.touchedBarGroupIndex;
////            } else {
////              touchedIndex = -1;
////            }
////          });
//        },
//      ),
      titlesData: FlTitlesData(
        show: true,
        bottomTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          getTitles: (double value) {
            switch (value.toInt()) {
              case 0:
                return 'M';
              case 1:
                return 'T';
              case 2:
                return 'W';
              case 3:
                return 'T';
              case 4:
                return 'F';
              case 5:
                return 'S';
              case 6:
                return 'S';
              default:
                return '';
            }
          },
        ),
        leftTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          getTitles: (double value) {
            return value.toInt().toString();
          },
        ),
      ),
      borderData: FlBorderData(
        show: false,
      ),
      barGroups: showingGroups(),
    );
  }
}
