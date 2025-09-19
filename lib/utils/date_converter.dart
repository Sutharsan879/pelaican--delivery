import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controller/splash_controller.dart';

class DateConverter {
  static String formatDate(DateTime dateTime) {
    return DateFormat('yyyy-MM-dd hh:mm:ss').format(dateTime);
  }

  static String estimatedDate(DateTime dateTime) {
    return DateFormat('dd MMM yyyy').format(dateTime);
  }

  static String dateTimeStringToDateOnly(String dateTime) {
    return DateFormat('dd MMM yyyy').format(DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime));
  }

  static DateTime dateTimeStringToDate(String dateTime) {
    return DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime);
  }

  static DateTime convertStringToDatetime(String dateTime) {
    return DateFormat("yyyy-MM-ddTHH:mm:ss.SSS").parse(dateTime);
  }

  static DateTime isoStringToLocalDate(String dateTime) {
    return DateFormat('yyyy-MM-ddTHH:mm:ss.SSS').parse(dateTime);
  }

  static int timeDistanceInMin(String time) {
    DateTime _currentTime = Get.find<SplashController>().currentTime;
    DateTime _rangeTime = dateTimeStringToDate(time);
    return _currentTime.difference(_rangeTime).inMinutes;
  }

  static bool isBeforeTime(String dateTime) {
    DateTime scheduleTime = dateTimeStringToDate(dateTime);
    return scheduleTime.isBefore(DateTime.now());
  }


  static int differenceInMinute(String deliveryTime, String orderTime, int processingTime, String scheduleAt) {
    // 'min', 'hours', 'days'
    int _minTime = processingTime ?? 0;
    if(deliveryTime.isNotEmpty && processingTime == null) {
      try {
        List<String> _timeList = deliveryTime.split('-'); // ['15', '20']
        _minTime = int.parse(_timeList[0]);
      }catch(e) {}
    }
    DateTime _deliveryTime = dateTimeStringToDate(scheduleAt != null ? scheduleAt : orderTime).add(Duration(minutes: _minTime));
    return _deliveryTime.difference(DateTime.now()).inMinutes;
  }

  static String dateTimeStringToDateTime(String dateTime) {
    return DateFormat('dd MMM yyyy  ${_timeFormatter()}').format(DateFormat('yyyy-MM-dd HH:mm:ss').parse(dateTime));
  }
  static String _timeFormatter() {
    return Get.find<SplashController>().configModel!.timeformat == '24' ? 'HH:mm' : 'hh:mm a';
  }
}
