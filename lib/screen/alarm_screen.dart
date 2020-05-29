import 'package:behend/entity/alarm_entity.dart';
import 'package:behend/provider/alarm_provider.dart';
import 'package:behend/screen/alarm_view_screen.dart';
import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:behend/utils/theme.dart';
import 'package:behend/utils/theme_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:provider/provider.dart';

class AlarmScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Consumer<AlarmProvider>(
      builder: (context, provider, child){
        return Expanded(
          child: Stack(
            alignment: AlignmentDirectional.bottomCenter,
            children: <Widget>[

              ListView.builder(
                itemCount: provider.getsavedAlarms() == null ? 0 : provider.getsavedAlarms().length,
                itemBuilder: (context, position) {
                  return getWidget(context, provider, position);
                },
              ),
              Padding(
                padding: EdgeInsets.only(bottom: 8.0),
                child: FloatingActionButton(
                  onPressed: (){
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => AlarmViewScreen()),
                    );
                  },
                  backgroundColor: AppColor.appYellowColor,
                  child: Icon(Icons.add),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget getWidget(BuildContext context, AlarmProvider provider, int position) {
    AlarmEntity entity = provider.getsavedAlarms()[position];
    return Container(
      margin: EdgeInsets.only(bottom: 8.0),
      padding: EdgeInsets.only(left: 20, right: 20.0),
      child: Card(
        clipBehavior: Clip.hardEdge,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(14.0))
        ),
        child: Padding(
          padding: EdgeInsets.fromLTRB(5.0, 5.0, 5.0, 5.0),
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 18.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Row(
                              children: <Widget>[
                                Container(
                                  height: 50,
                                  width: 50,
                                  child: Image.asset(AppIcons.memory_path, color: Colors.white,),
                                  decoration: BoxDecoration(
                                    shape: BoxShape.rectangle,
                                    color: AppColor.appPinkColor,
                                    borderRadius: BorderRadius.all(Radius.circular(14.0))
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(left: 16.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: <Widget>[
                                       Text(entity.time , style: AppFont.getCircular26Style(), ),
                                      Text(entity.title, style: AppFont.getRoboto14Style(color: AppColor.appGreyColor),)
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    CupertinoSwitch(
                      activeColor: AppColor.appPinkColor,
                      trackColor: AppColor.appBackgroundColor,

                      value: true,
                      onChanged: (value) {},
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 10.0,
              ),
              Container(
                height: 50,
                padding: EdgeInsets.only(left: 10.0, right: 10.0),
                decoration: BoxDecoration(
                  color: AppColor.appPinkColor.withOpacity(0.15),
                  borderRadius: BorderRadius.all(Radius.circular(15)),
                  shape: BoxShape.rectangle
                ),
                child: Row(

                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.only(left: 10.0),
                      child: Text("Mon", style: AppFont.getRoboto12Style(color: AppColor.appPinkColor),),
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 10.0),
                      child: Text("Tue", style: AppFont.getRoboto12Style(color: AppColor.appPinkColor),),
                    )

                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
