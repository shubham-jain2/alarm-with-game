import 'package:behend/utils/app_color.dart';
import 'package:behend/utils/app_font.dart';
import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_swiper/flutter_swiper.dart';

class EasySortScreen extends StatelessWidget {
  SwiperController _controller = SwiperController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.appRedColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(120.0),
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Text("Easy Sort", style: AppFont.getCircular20Style(color: Colors.white),),
              Text("Sort the objects correctly to the right or left", style:  AppFont.getRoboto12Style(color: Colors.white),),
              SizedBox(height: 20,),
              Text("10", style: AppFont.getCircular26Style(color: Colors.white),),
            ],
          ),
        ),
      ),
      body: Align(
        alignment: Alignment.center,
        child: Container(
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //crossAxisAlignment: ,
            children: <Widget>[
              GestureDetector(
                child: Image.asset(AppImages.blue_left),
                onTap: () => _controller.previous(animation: true),
              ),
              Expanded(
                child: AspectRatio(
                  aspectRatio: 1.0,
                  child: Container(

                    child: Swiper(
                      controller: _controller,
                      itemBuilder: (BuildContext context, int index) {
                        return Container(
                          child: Image.asset(
                            AppImages.logo_green,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20.0),
                            color: Colors.white,
                          ),
                        );
                      },
                      viewportFraction: 1,
                      scale: 1.0,
                      itemCount: 3,
                      //pagination: new SwiperPagination(),
                      //control: new SwiperControl(),
                      itemWidth: MediaQuery.of(context).size.width * 0.7,
                      itemHeight: MediaQuery.of(context).size.width * 0.7,
                      layout: SwiperLayout.TINDER,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                child: Image.asset(AppImages.green_right),
                onTap: () => _controller.next(animation: true),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
