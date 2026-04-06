import 'package:althfeth/utils/ConnectivityHelper.dart';
import 'package:althfeth/utils/LocalDatabase.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';


RxMap<String, dynamic> holidayData = RxMap<String, dynamic>();
RxList<Map<String, dynamic>> specialDaysData = RxList<Map<String, dynamic>>();
const int adminRole=2;

const String adminModEmail="m";
const String adminModPass="&&";
const int teacherRole=4;
const int committeeRole=5;
late LocalDatabase localDb;
late ConnectivityHelper connectivityHelper;
late Database db;


// bool isTimeBetween() {
//   DateTime now = DateTime.now();
//
//   int hour = now.hour;
//   int minute = now.minute;
//
//   // تحويل الوقت إلى دقائق لتسهيل المقارنة
//   int totalMinutes = hour * 60 + minute;
//   int startMinutes = 13 * 60 + 30; // 1:30 PM
//   int endMinutes = 17 * 60 + 30;   // 5:30 PM
//   // working_hours=={id: 1, id_circle: 79, start_time: 13:30:00, end_time: 17:00:00}
//   return totalMinutes >= startMinutes && totalMinutes <= endMinutes;
// }


bool isTimeBetween() {
  DateTime now = DateTime.now();

  // الوقت الحالي بالدقائق
  int totalMinutes = now.hour * 60 + now.minute;
  int defaultStartMinutes = 13 * 60 + 30; // 1:30 PM
  int defaultEndMinutes   = 17 * 60 + 30; // 5:30 PM
  int startMinutes=0;
  int endMinutes=0;

  // // القيم الافتراضية
  // int defaultStartMinutes = 13 * 60 + 30; // 1:30 PM
  // int defaultEndMinutes   = 17 * 60 + 30; // 5:30 PM


  // تحقق من وجود working_hours وقيم start/end
  if (working_hours == null ||
      working_hours?['start_time'] == null ||
      working_hours?['end_time'] == null) {
    startMinutes = defaultStartMinutes;
    endMinutes   = defaultEndMinutes;

  } else {
    // تحويل start_time و end_time من string "HH:mm:ss" إلى دقائق
    String startTimeStr = working_hours?['start_time'];
    String endTimeStr   = working_hours?['end_time'];

    List<String> startParts = startTimeStr.split(':');
    List<String> endParts   = endTimeStr.split(':');


    startMinutes = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
    endMinutes   = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);
  }

  return totalMinutes >= startMinutes && totalMinutes <= endMinutes;
}

// bool isTimeBetween() {
//   if (working_hours == null) return false; // لو ما في ساعات عمل
//
//   DateTime now = DateTime.now();
//
//   // الوقت الحالي بالدقائق
//   int totalMinutes = now.hour * 60 + now.minute;
//
//   // تحويل start_time و end_time من string "HH:mm:ss" إلى دقائق
//   String startTimeStr = working_hours?['start_time']; // مثال: "13:30:00"
//   String endTimeStr   = working_hours?['end_time'];   // مثال: "17:00:00"
//
//   List<String> startParts = startTimeStr.split(':');
//   List<String> endParts   = endTimeStr.split(':');
//   print("startParts====${startParts}");
//   print("endParts====${endParts}");
//   int startMinutes = int.parse(startParts[0]) * 60 + int.parse(startParts[1]);
//   int endMinutes   = int.parse(endParts[0]) * 60 + int.parse(endParts[1]);
//
//   return totalMinutes >= startMinutes && totalMinutes <= endMinutes;
// }


Map data_user_globle={};
Map? working_hours={};
List<Map<String, dynamic>> dataNewsGloble=[];