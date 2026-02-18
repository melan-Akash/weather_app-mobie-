import 'package:intl/intl.dart';

class DateFormatter {

  static String formatFullDate(DateTime date) {
    return DateFormat('EEEE, d MMM yyyy').format(date);
  }

  static String formatTime(DateTime date) {
    return DateFormat('hh:mm a').format(date);
  }

}