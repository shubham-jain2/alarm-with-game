import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class AlarmScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {

    return ListView.builder(
      itemCount: 10,
      itemBuilder: (context, position){
        return getWidget();
      },

    );
  }

  Widget getWidget() {
    return Card (
      child: Column(
        children: [
          Row()
        ],
      ),
    );
  }


}