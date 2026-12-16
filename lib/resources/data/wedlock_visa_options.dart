// Wedlock — one Australian residency/visa list, replacing the two that are in
// build 2.0.0+20.
//
// Names follow the Department of Home Affairs as at December 2026. The
// Temporary Skill Shortage visa (subclass 482) was replaced by the Skills in
// Demand visa on 7 December 2024 and Home Affairs now lists the old 482
// streams under repealed visas, so "Temporary Skill Shortage" has been
// dropped.
//
// Both screens must use this list. Today one screen is labelled "Residency
// Visa status" and the other "Australian visa status", and they offer
// different options, so the same person can be recorded two different ways.

/// The label both screens use. Pick one and use it everywhere.
const String kVisaFieldLabel = 'Australian visa status';
const String kVisaFieldHint  = 'Select your status';

/// Australian and New Zealand citizens have no Australian visa status, so the
/// visa field is hidden for them and the matching citizen option is saved
/// instead. This keeps citizenship and visa status from contradicting each
/// other (patch kit section 06, option a).
String? visaStatusImpliedByCitizenship(String citizenship) {
  final String c = citizenship.trim().toLowerCase();
  if (c == 'australian' || c == 'australia') return 'Australian citizen';
  if (c == 'new zealander' || c == 'new zealand') return 'New Zealand citizen';
  return null;
}

/// `value` is what you store. Never change a stored value once members have
/// data against it — add a new one and migrate instead.
class VisaOption {
  final String value;
  final String label;
  const VisaOption(this.value, this.label);
}

const List<VisaOption> kVisaOptions = <VisaOption>[
  VisaOption('citizen_au',        'Australian citizen'),
  VisaOption('citizen_nz',        'New Zealand citizen'),
  VisaOption('permanent_resident','Permanent resident'),

  VisaOption('partner_perm',      'Partner visa, permanent (subclass 801 or 100)'),
  VisaOption('partner_temp',      'Partner visa, temporary (subclass 820 or 309)'),

  VisaOption('skilled_189',       'Skilled Independent (subclass 189)'),
  VisaOption('skilled_190',       'Skilled Nominated (subclass 190)'),
  VisaOption('skilled_491',       'Skilled Work Regional (subclass 491)'),
  VisaOption('ens_186',           'Employer Nomination Scheme (subclass 186)'),
  VisaOption('sid_482',           'Skills in Demand (subclass 482)'),

  VisaOption('graduate_485',      'Temporary Graduate (subclass 485)'),
  VisaOption('student_500',       'Student (subclass 500)'),
  VisaOption('whv_417_462',       'Working Holiday (subclass 417 or 462)'),
  VisaOption('visitor_600',       'Visitor (subclass 600)'),

  VisaOption('bridging',          'Bridging visa'),
  VisaOption('other',             'Another visa'),
  VisaOption('not_said',          'Prefer not to say'),
];

// Mapping from the two old lists, for migrating data already collected.
// Anything not listed here already matches a value above.
const Map<String, String> kVisaMigration = <String, String>{
  // List A — the "Residency Visa status" screen
  'Skilled Independent Visa (Subclass 189)'     : 'skilled_189',
  'Skilled Nominated Visa (Subclass 190)'       : 'skilled_190',
  'Skilled Work Regional Visa (Subclass 491)'   : 'skilled_491',
  'Employer Nomination Scheme (Subclass 186)'   : 'ens_186',
  'Temporary Skill Shortage (Subclass 482)'     : 'sid_482',
  'Temporary Graduate Visa (Subclass 485)'      : 'graduate_485',
  'Student Visa (Subclass 500)'                 : 'student_500',
  'Working Holiday Visa (Subclass 417/462)'     : 'whv_417_462',
  'Visitor / Tourist Visa (Subclass 600)'       : 'visitor_600',
  'Bridging Visa (A / B / C)'                   : 'bridging',
  // 820/801/309 were one option on this screen. They cannot be split without
  // asking, so send these members back to the question rather than guessing.
  'Partner / Spouse Visa (Subclass 820/801/309)': 'ASK_AGAIN',

  // List B — the "Australian visa status" screen
  'Skilled Independent (subclass 189)'          : 'skilled_189',
  'Skilled Nominated (subclass 190)'            : 'skilled_190',
  'Skilled Work Regional (subclass 491)'        : 'skilled_491',
  'Employer Nomination Scheme (subclass 186)'   : 'ens_186',
  'Skills in Demand (subclass 482)'             : 'sid_482',
  'Temporary Graduate (subclass 485)'           : 'graduate_485',
  'Student (subclass 500)'                      : 'student_500',
  'Visitor (subclass 600)'                      : 'visitor_600',
  'Partner, permanent (subclass 801)'           : 'partner_perm',
  'Partner, offshore permanent (subclass 100)'  : 'partner_perm',
  'Partner, temporary (subclass 820)'           : 'partner_temp',
  'Partner, offshore temporary (subclass 309)'  : 'partner_temp',
  'Bridging visa A'                             : 'bridging',
  'Bridging visa B'                             : 'bridging',
  'Bridging visa C'                             : 'bridging',
};
