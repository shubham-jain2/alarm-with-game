import 'dart:math';

import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/material.dart';
import 'package:charts_flutter/flutter.dart' as charts;
import 'package:percent_indicator/circular_percent_indicator.dart';

class StatsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return Column(
      children: <Widget>[
        _getCrown(context),
        SizedBox(
          height: 10.0,
        ),
        _getGraph(context)
      ],
    );
  }


  Widget _getCrown(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.2,
      padding: EdgeInsets.only(left: 20.0, right: 20.0),
      child: Card (
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15.0))
        ),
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
              percent: 0.5,
              lineWidth: 8.0,
              center: Image.asset(AppImages.crown),
            ),
            Container(
              padding: EdgeInsets.only(left: 10.0),
              width: 200,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                 ThemeHelper.heading4Text(context, "12 Crowns"),

                  Text("Wake up on time everyday of the week to earn crowns!!", style: ThemeHelper.body2Style(context).copyWith(color: AppColor.appGreyColor),)

                ],

              ),
            )

          ],

          ),
        ),

      ),
    );
  }

  Widget _getGraph(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 20, right: 20.0),
      width: MediaQuery.of(context).size.height * 0.7,
      height: MediaQuery.of(context).size.height * 0.6,
      child: Card(
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(15.0))
        ),
        child: Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  IconButton(icon: Icon(Icons.arrow_back_ios),),
                  GestureDetector(
                    onTap: () {},
                    child: ThemeHelper.heading4Text(context, "May"),
                  ),
                  IconButton(icon: Icon(Icons.arrow_forward_ios))
                ],
              ),
              Expanded(child: SimpleBarChart.withSampleData()),
              Column(
                crossAxisAlignment: CrossAxisAlignment.center,

                children: <Widget>[
                  ThemeHelper.heading4Text(context, "12 Crowns"),
                  Text("Wake up on time everyday of the week to earn crowns!!", style: ThemeHelper.body2Style(context).copyWith(color: AppColor.appGreyColor), textAlign: TextAlign.center,)
                ],

              ),
            ],
          ),
        ),
        ),
    );


  }

}

class SimpleBarChart extends StatelessWidget {
  final List<charts.Series> seriesList;
  final bool animate;

  SimpleBarChart(this.seriesList, {this.animate});

  /// Creates a [BarChart] with sample data and no transition.
  factory SimpleBarChart.withSampleData() {
    return new SimpleBarChart(
      _createSampleData(),
      // Disable animations for image tests.
      animate: false,
    );
  }

  // EXCLUDE_FROM_GALLERY_DOCS_START
  // This section is excluded from being copied to the gallery.
  // It is used for creating random series data to demonstrate animation in
  // the example app only.
  factory SimpleBarChart.withRandomData() {
    return new SimpleBarChart(_createRandomData());
  }

  /// Create random data.
  static List<charts.Series<OrdinalSales, String>> _createRandomData() {
    final random = new Random();

    final data = [
      new OrdinalSales('2014', random.nextInt(5)),
      new OrdinalSales('2015', random.nextInt(5)),
      new OrdinalSales('2016', random.nextInt(5)),
      new OrdinalSales('2017', random.nextInt(5)),
    ];

    return [
      new charts.Series<OrdinalSales, String>(
        id: 'Sales',
        colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,
        domainFn: (OrdinalSales sales, _) => sales.year,
        measureFn: (OrdinalSales sales, _) => sales.sales,
        data: data,
      )
    ];
  }
  // EXCLUDE_FROM_GALLERY_DOCS_END

  @override
  Widget build(BuildContext context) {
    return new charts.BarChart(
      seriesList,
      animate: animate,
      defaultRenderer: charts.BarRendererConfig(
        // By default, bar renderer will draw rounded bars with a constant
        // radius of 30.
        // To not have any rounded corners, use [NoCornerStrategy]
        // To change the radius of the bars, use [ConstCornerStrategy]
        fillPattern: charts.FillPatternType.solid,
          cornerStrategy: const charts.ConstCornerStrategy(30)),

    );
  }

  /// Create one series with sample hard coded data.
  static List<charts.Series<OrdinalSales, String>> _createSampleData() {
    final data = [
      OrdinalSales('S', 5),
      OrdinalSales('M', 4),
      OrdinalSales('T', 2),
      OrdinalSales('W', 0),
      OrdinalSales('T', 3),
      OrdinalSales('F', 4),
      OrdinalSales('S', 4),


    ];

    return [
      charts.Series<OrdinalSales, String>(
        id: 'Sales',
        colorFn: (_, __) => charts.MaterialPalette.blue.shadeDefault,

        domainFn: (OrdinalSales sales, _) => sales.year,
        measureFn: (OrdinalSales sales, _) => sales.sales,
        data: data,
      )
    ];
  }
}

/// Sample ordinal data type.
class OrdinalSales {
  final String year;
  final int sales;

  OrdinalSales(this.year, this.sales);
}