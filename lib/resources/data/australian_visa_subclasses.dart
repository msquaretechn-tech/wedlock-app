/// Wedlock — Australian visa status options.
///
/// Covers audit issue 38. Replaces the current list, which offers J-1 Exchange Visa,
/// F-1 Student Visa and EB-5 Investor Visa. Those are United States categories and do
/// not exist in Australia, under a field labelled "Australian visa status".
///
/// `code` is what you store. `label` is what the member sees.
/// Keep `code` stable, because existing records refer to it.

import 'wedlock_visa_options.dart';

class VisaStatus {
  final String code;
  final String label;
  const VisaStatus(this.code, this.label);
}

final List<VisaStatus> australianVisaStatuses = kVisaOptions
    .map((VisaOption o) => VisaStatus(o.value, o.label))
    .toList(growable: false);

/// Codes retired from the old list. Any member record still holding one of these
/// should be migrated to 'other' and the member prompted to update their profile.
const List<String> retiredVisaCodes = <String>[
  'j1_exchange',    // J-1 Exchange Visa — United States
  'f1_student',     // F-1 Student Visa — United States
  'eb5_investor',   // EB-5 Investor Visa — United States
];
