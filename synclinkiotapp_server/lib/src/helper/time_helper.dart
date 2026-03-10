// src/utils/time_helper.dart
import 'package:synclinkiotapp_server/src/generated/protocol.dart';

class TimeHelper {
  static bool isInRange(DateTime now, String startStr, String stopStr) {
    final startParts = startStr.split(':').map(int.parse).toList();
    final stopParts = stopStr.split(':').map(int.parse).toList();
    
    final start = DateTime(now.year, now.month, now.day, startParts[0], startParts[1]);
    final stop = DateTime(now.year, now.month, now.day, stopParts[0], stopParts[1]);
    
    return now.isAfter(start) && now.isBefore(stop);
  }

  static Weekend getWeekdayString(int weekday) {
    const map = {
      1: Weekend.Monday, 2: Weekend.Tuesday, 3: Weekend.Wednesday, 
      4: Weekend.Thursday, 5: Weekend.Friday, 6: Weekend.Saturday, 7: Weekend.Sunday
    };
    return map[weekday] ?? Weekend.Monday;
  }
}