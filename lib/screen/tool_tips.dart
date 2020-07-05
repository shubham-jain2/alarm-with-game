import 'package:behend/utils/app_images.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:showcaseview/tooltip_widget.dart';

class exampleToolTips extends StatefulWidget {
  @override
  _exampleToolTipsState createState() => _exampleToolTipsState();
}

class _exampleToolTipsState extends State<exampleToolTips> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
   return Scaffold(
     appBar: PreferredSize(
       preferredSize: Size.fromHeight(40),
       child: Tooltip(
         preferBelow: true,
           height: 100,
           decoration: BoxDecoration(
             color: Colors.blue
           ),
           message: "This is message",
           child: Image.asset(AppImages.logo)),
     ),
     body:  Container(
       child: Tooltip(
         message: "This is another message",
         child: Image.asset(AppImages.face6),
       ),
     ),

   );
  }
}