import 'package:behend/entity/stats_provider.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

class StatsScreen extends StatelessWidget {
  final years = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug","Sep","Oct","Nov","Dec"];

  @override
  Widget build(BuildContext context) {
    return Consumer<StatsProvider>(
      builder: (BuildContext context, StatsProvider value, Widget child) {
        if (value.currentWeekDate == null){
          value.changeWeekToPrevious(false);
        }
        return Column(
          children: <Widget>[
            SizedBox(
              height: 10.0,
            ),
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
                percent: (7 - DateTime.now().weekday) / 10,//provider.getcrowns() / 100,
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
                        "Crowns",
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
                      onPressed: ()  => provider.changeWeekToPrevious(true),
                    ),
                    DropdownButton<String>(
                      items: years.map((String value) {
                        return DropdownMenuItem<String>(
                          value: value,
                          child: Text(
                            value,
                            style: AppFont.getCircular18Style(),
                          ),
                        );
                      }).toList(),
                      onChanged: (item){
                        provider.onChangeMonth(years.indexOf(item));
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_forward_ios),
                      onPressed: () => provider.changeWeekToPrevious(true),
                    )
                  ],
                ),
                SizedBox(
                  height: 20.0,
                ),
                Expanded(child: BarChartSample1(provider)),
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

class BarChartSample1 extends StatelessWidget {

  final Color barBackgroundColor = AppColor.primaryColor.withOpacity(0.2);
  final Duration animDuration = const Duration(milliseconds: 250);
  final StatsProvider provider;
  final weekNames = ["M", "T", "W", "T","F","S", "S"];

  BarChartSample1(this.provider);


  @override
  Widget build(BuildContext context) {
    return BarChart(
      mainBarData(),
      swapAnimationDuration: animDuration,
    );
  }

  BarChartGroupData makeGroupData(int x, double y) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          y: y,
            color: AppColor.primaryColor,
          width: 16,
          backDrawRodData: BackgroundBarChartRodData(
            y: 20,
            show: true,
            color: barBackgroundColor,
          ),
        ),
      ],
    );
  }

  List<BarChartGroupData> showingGroups() => List.generate(7, (i) {
        switch (i) {
          case 0:
            return makeGroupData(0, 2);
          case 1:
            return makeGroupData(1, 10,);
          case 2:
            return makeGroupData(2, 14, );
          case 3:
            return makeGroupData(3, 9);
          case 4:
            return makeGroupData(4, 4);
          case 5:
            return makeGroupData(5, 13);
          case 6:
            return makeGroupData(6, 20,);
          default:
            return null;
        }
      });

  BarChartData mainBarData() {
    return BarChartData(
      titlesData: FlTitlesData(
        show: true,

        leftTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          interval: 5,
          getTitles: (double value) {
            return value.toInt().toString();
          },
        ),
        bottomTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          getTitles: (double value) {
          final index = value.toInt();
          return '${provider.currentWeekDate[index].day} \n ${weekNames[index]}';
          },
        ),
        topTitles: SideTitles(
          showTitles: true,
          textStyle: AppFont.getRoboto12Style(color: AppColor.appGreyColor),
          margin: 16,
          getTitles: (double value) {
            final index = value.toInt();
           return "${provider.currentWeekDate[index].day} \n ${weekNames[index]}";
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
