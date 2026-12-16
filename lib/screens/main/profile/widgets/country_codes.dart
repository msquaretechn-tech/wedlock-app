class CountryCode {
  final String iso;
  final String name;
  final String dial; // e.g. "+61"
  const CountryCode(this.iso, this.name, this.dial);

  /// Flag emoji built from the ISO-3166 alpha-2 code.
  String get flag => String.fromCharCodes(
      iso.toUpperCase().codeUnits.map((c) => 0x1F1E6 + c - 0x41));

  String get label => '$flag $dial';
}

const List<CountryCode> kCountryCodes = [
  CountryCode('AU', 'Australia', '+61'),
  CountryCode('IN', 'India', '+91'),
  CountryCode('NZ', 'New Zealand', '+64'),
  CountryCode('US', 'United States', '+1'),
  CountryCode('CA', 'Canada', '+1'),
  CountryCode('GB', 'United Kingdom', '+44'),
  CountryCode('AE', 'United Arab Emirates', '+971'),
  CountryCode('SG', 'Singapore', '+65'),
  CountryCode('MY', 'Malaysia', '+60'),
  CountryCode('ID', 'Indonesia', '+62'),
  CountryCode('PH', 'Philippines', '+63'),
  CountryCode('TH', 'Thailand', '+66'),
  CountryCode('VN', 'Vietnam', '+84'),
  CountryCode('HK', 'Hong Kong', '+852'),
  CountryCode('CN', 'China', '+86'),
  CountryCode('JP', 'Japan', '+81'),
  CountryCode('KR', 'South Korea', '+82'),
  CountryCode('PK', 'Pakistan', '+92'),
  CountryCode('BD', 'Bangladesh', '+880'),
  CountryCode('LK', 'Sri Lanka', '+94'),
  CountryCode('NP', 'Nepal', '+977'),
  CountryCode('FJ', 'Fiji', '+679'),
  CountryCode('ZA', 'South Africa', '+27'),
  CountryCode('KE', 'Kenya', '+254'),
  CountryCode('NG', 'Nigeria', '+234'),
  CountryCode('SA', 'Saudi Arabia', '+966'),
  CountryCode('QA', 'Qatar', '+974'),
  CountryCode('KW', 'Kuwait', '+965'),
  CountryCode('IE', 'Ireland', '+353'),
  CountryCode('DE', 'Germany', '+49'),
  CountryCode('FR', 'France', '+33'),
  CountryCode('IT', 'Italy', '+39'),
  CountryCode('ES', 'Spain', '+34'),
  CountryCode('NL', 'Netherlands', '+31'),
  CountryCode('CH', 'Switzerland', '+41'),
  CountryCode('BR', 'Brazil', '+55'),
  CountryCode('MX', 'Mexico', '+52'),
];

/// Splits "+919990998285" into (India, "9990998285"). Longest dial code wins;
/// returns null for the country when the number has no "+" prefix.
({CountryCode? country, String number}) splitPhone(String? raw) {
  final value = (raw ?? '').replaceAll(RegExp(r'[\s\-()]'), '');
  if (!value.startsWith('+')) return (country: null, number: value);
  CountryCode? best;
  for (final c in kCountryCodes) {
    if (value.startsWith(c.dial) &&
        (best == null || c.dial.length > best.dial.length)) {
      best = c;
    }
  }
  return best == null
      ? (country: null, number: value.substring(1))
      : (country: best, number: value.substring(best.dial.length));
}
