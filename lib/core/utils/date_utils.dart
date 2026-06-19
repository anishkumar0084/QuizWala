import 'package:intl/intl.dart';

class DateUtilsQw {
  DateUtilsQw._();

  static String formatDayMonth(DateTime date) {
    return DateFormat('d MMM').format(date);
  }

  static String formatFull(DateTime date) {
    return DateFormat.yMMMd().format(date);
  }
}
