import 'package:shamsi_date/shamsi_date.dart';

class DateService {
  static String toShamsi(DateTime date) {
    final j = Jalali.fromDateTime(date);

    return '${j.year}/${j.month}/${j.day}';
  }
}