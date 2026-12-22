/// The text shown after a plan's price, e.g. "A$49.99 for 3 months".
///
/// Plans are fixed-term and do not renew, so this must never use "/month" or
/// "/12 months": a slash reads as a repeating charge.
///
/// Returns an empty string when the duration is unknown, rather than guessing.
String planTermText(int? months) {
  if (months == null || months <= 0) return '';
  return months == 1 ? ' for 1 month' : ' for $months months';
}
