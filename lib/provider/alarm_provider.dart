import 'package:behend/entity/alarm_entity.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class AlarmProvider extends ChangeNotifier {

 AlarmEntity _currentAlarm = AlarmEntity();


 List<int> getRepeatDays() {
   return _currentAlarm.repeatDays;
 }

 String getTime() {
   return _currentAlarm.time;
 }

 void setTime(TimeOfDay tod){
   final now = new DateTime.now();
   final dt = DateTime(now.year, now.month, now.day, tod.hour, tod.minute);
   final format = DateFormat.jm();  //"6:00 AM"
   _currentAlarm.time = format.format(dt);
   notifyListeners();
 }

  String getAlarmTitle() {
   return _currentAlarm.title;
  }

String setAlarmTitle(String title) {
   _currentAlarm.title = title;
   notifyListeners();
}


 void setRepeatfor(int day) {
   if (_currentAlarm.repeatDays.contains(day)){
    _currentAlarm.repeatDays.remove(day);
   }else{
     _currentAlarm.repeatDays.add(day);
   }
   notifyListeners();
 }

 bool isReminder() {
 return _currentAlarm.isReminder;
 }

 void setalarmType(bool toReminder) {
   _currentAlarm.isReminder = toReminder;
   notifyListeners();
 }

 void saveAlarm(BuildContext context) {
   showDialog(context: context,
   builder: (BuildContext context){
     return AlertDialog(
       title: Text("Save"),
       content: Text("Do you really want to save this"),
       actions: <Widget>[
         FlatButton(
           onPressed: () => Navigator.of(context).pop(),
           child: Text("Cancel"),
         ),
         FlatButton(
           onPressed: () => Navigator.of(context).pop(),
           child: Text("Ok"),
         )
       ],

     );
   }
   );


 }
}