import 'package:intl/intl.dart';

/// Time of birth is shown and saved in 24-hour form, e.g. "16:54".
/// Older profiles may hold "4:54 PM"; this converts those too.
/// Returns the input unchanged if it is not a recognisable time.
String toTime24(String? raw) {
  final String s = (raw ?? '').trim();
  if (s.isEmpty) return s;
  for (final String pattern in ['HH:mm', 'H:mm', 'h:mm a', 'hh:mm a']) {
    try {
      return DateFormat('HH:mm').format(DateFormat(pattern).parseStrict(s));
    } catch (_) {}
  }
  return s;
}
