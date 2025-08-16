import 'package:intl/intl.dart';

class Helper {
  static formattedDate(String date, String format, {String locale = 'id_ID'}) {
    try {
      DateTime dateTime = DateTime.parse(date);
      return DateFormat(format, locale).format(dateTime);
    } catch (exc) {
      return "Invalid date";
    }
  }
}
