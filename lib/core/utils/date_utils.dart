import 'package:intl/intl.dart';

extension DateTimeFormat on DateTime {
  String toTimeString() => DateFormat('HH:mm').format(this);
  String toDateString() => DateFormat('MMM d, y').format(this);
  String toDateTimeString() => DateFormat('MMM d, HH:mm').format(this);
}
