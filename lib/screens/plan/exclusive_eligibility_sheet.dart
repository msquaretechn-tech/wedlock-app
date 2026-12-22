// Shown before every Exclusive purchase (new, upgrade or renewal), matching
// the web's ExclusiveEligibilityModal: the member must tick every criterion
// before the store purchase starts. Ticks reset each time it opens.

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../app/models/my_details_model.dart';
import '../../app/repository/my_details_repository.dart';
import '../../theme/wedlock_theme.dart';
import '../onboarding/exclusive_criteria.dart';
import '../onboarding/exclusive_criteria_list.dart';

enum ExclusiveEligibilityResult { eligible, back, cancel }

/// Opens the checklist. Returns [ExclusiveEligibilityResult.eligible] only
/// when every criterion was ticked and Continue was pressed; dismissing the
/// sheet counts as [ExclusiveEligibilityResult.back].
Future<ExclusiveEligibilityResult> showExclusiveEligibilitySheet(
    BuildContext context) async {
  final ExclusiveEligibilityResult? result =
      await showModalBottomSheet<ExclusiveEligibilityResult>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: WedlockExclusive.page,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const _ExclusiveEligibilitySheet(),
  );
  return result ?? ExclusiveEligibilityResult.back;
}

class _ExclusiveEligibilitySheet extends StatefulWidget {
  const _ExclusiveEligibilitySheet();

  @override
  State<_ExclusiveEligibilitySheet> createState() =>
      _ExclusiveEligibilitySheetState();
}

class _ExclusiveEligibilitySheetState
    extends State<_ExclusiveEligibilitySheet> {
  static const String _ageStatement = 'You are 18 or over.';
  static const String _qualificationStatement =
      'You hold a bachelor’s degree or above.';
  static const String _incomeStatement = 'You earn A\$100,000 or more.';

  final MyDetailsRepository _myDetailsRepository = MyDetailsRepository();
  final Set<String> _ticked = <String>{};
  final Map<String, String> _unmetReasons = <String, String>{};

  bool _loading = true;
  String? _loadError;

  List<Criterion> get _needed => exclusiveCriteriaToTick;

  int get _done =>
      _needed.where((Criterion c) => _ticked.contains(c.statement)).length;

  bool get _eligibleFromProfile =>
      !_loading && _loadError == null && _unmetReasons.isEmpty;

  bool get _complete => _eligibleFromProfile && _done == _needed.length;

  @override
  void initState() {
    super.initState();
    _checkProfileEligibility();
  }

  Future<void> _checkProfileEligibility() async {
    setState(() {
      _loading = true;
      _loadError = null;
      _unmetReasons.clear();
    });

    try {
      final dynamic response = await _myDetailsRepository.getMyDetails();
      if (!mounted) return;
      if (response == null) {
        setState(() {
          _loading = false;
          _loadError = 'Could not verify your profile eligibility.';
        });
        return;
      }

      final MyDetailsModel parsed = MyDetailsModel.fromJson(response);
      final Data? profile = (parsed.data != null && parsed.data!.isNotEmpty)
          ? parsed.data!.first
          : null;

      if (profile == null) {
        setState(() {
          _loading = false;
          _loadError = 'Profile details are not available yet.';
        });
        return;
      }

      final Map<String, String> unmet = <String, String>{};

      // 1. Age >= 18
      final String? ageRaw = profile.basicLifestye?.age?.trim();
      final int? age = ageRaw == null ? null : int.tryParse(ageRaw);
      if (age == null) {
        unmet[_ageStatement] = 'Your profile age is missing. Must be 18 or over.';
      } else if (age < 18) {
        unmet[_ageStatement] = 'Your profile age is $age. Must be 18 or over.';
      }

      // 2. Qualification: graduate (bachelor's) and above
      final String? qualification = profile.educationAndFinancial?.qualification;
      if (!_meetsQualification(qualification)) {
        final String display =
            (qualification == null || qualification.trim().isEmpty)
                ? 'Not specified'
                : qualification.trim();
        unmet[_qualificationStatement] =
            'Your profile lists "$display". Must be a bachelor’s degree or above.';
        _ticked.remove(_qualificationStatement);
      } else {
        _ticked.add(_qualificationStatement);
      }

      // 3. Income: A$100,000 or more
      final String? income = profile.educationAndFinancial?.income;
      if (!_meetsIncome(income)) {
        final String display = (income == null || income.trim().isEmpty)
            ? 'Not specified'
            : income.trim();
        unmet[_incomeStatement] =
            'Your profile lists "$display". Must be A\$100,000 or more.';
        _ticked.remove(_incomeStatement);
      } else {
        _ticked.add(_incomeStatement);
      }

      setState(() {
        _unmetReasons.addAll(unmet);
        _loading = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError =
            'Could not load your profile to verify eligibility. Please try again.';
      });
    }
  }

  static bool _meetsQualification(String? raw) {
    if (raw == null || raw.trim().isEmpty) return false;
    final String q = raw.trim().toLowerCase();

    // Explicitly reject below-graduate / non-qualifying values.
    if (q == 'other' ||
        q.contains('high school') ||
        q.contains('secondary') ||
        q.contains('primary') ||
        q.contains('undergraduate') ||
        q.contains('non-graduate') ||
        q.contains('below') ||
        q.contains('certificate') ||
        q.contains('vocational') ||
        q.contains('tafe') ||
        q.contains('no formal') ||
        q == 'none') {
      return false;
    }

    // Plain diploma (not graduate/postgraduate diploma) is below degree level.
    if (q.contains('diploma') &&
        !q.contains('graduate') &&
        !q.contains('post')) {
      return false;
    }

    // Graduate and above.
    const List<String> qualifying = <String>[
      'bachelor',
      'graduate',
      'postgraduate',
      'post-graduate',
      'post graduate',
      'master',
      'doctor',
      'phd',
      'mba',
      'llb',
      'mbbs',
      'honours',
      'honors',
      'degree',
      'jd',
      'md',
    ];
    return qualifying.any(q.contains);
  }

  static bool _meetsIncome(String? raw) {
    if (raw == null || raw.trim().isEmpty) return false;
    final String s = raw.trim().toLowerCase().replaceAll(',', '');

    // Reject ranges/labels that explicitly indicate below $100,000 or unknown.
    if (s.contains('below') ||
        s.contains('under') ||
        s.contains('less than') ||
        s.contains('prefer not') ||
        s.contains('rather not') ||
        s.contains('no income') ||
        s.contains('none') ||
        s.contains('nil') ||
        s.contains('unemployed') ||
        s.contains('student') ||
        s == 'other') {
      return false;
    }

    final Iterable<RegExpMatch> matches =
        RegExp(r'(\d+(?:\.\d+)?)\s*(k)?').allMatches(s);
    final List<double> amounts = <double>[];
    for (final RegExpMatch m in matches) {
      final double? value = double.tryParse(m.group(1) ?? '');
      if (value == null) continue;
      final bool isK = m.group(2) == 'k';
      amounts.add(isK ? value * 1000 : value);
    }

    if (amounts.isEmpty) return false;

    // For a range like "75,000 - 100,000", check the lower bound so we don't
    // treat someone below $100,000 as eligible.
    return amounts.first >= 100000;
  }

  Future<void> _onContinue() async {
    if (!_complete) return;
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setBool('exclusiveEligible', true);
    if (!mounted) return;
    Navigator.of(context).pop(ExclusiveEligibilityResult.eligible);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.92,
      child: Column(
        children: <Widget>[
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
              children: <Widget>[
                const Text(
                  'Exclusive Plan Eligibility Criteria',
                  style: TextStyle(
                    fontSize: 20,
                    height: 1.25,
                    fontWeight: FontWeight.w600,
                    color: WedlockExclusive.text,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'To maintain the quality, integrity, and exclusivity of our '
                  'membership community, applicants for an Exclusive profile '
                  'should generally meet the following criteria:',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: WedlockExclusive.text,
                  ),
                ),
                const SizedBox(height: 16),
                if (_loading)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 32),
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.white),
                    ),
                  )
                else if (_loadError != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0x33E53935),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFFFB4AB)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          _loadError!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        TextButton(
                          onPressed: _checkProfileEligibility,
                          style: TextButton.styleFrom(
                            padding: EdgeInsets.zero,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                else ...<Widget>[
                  if (_unmetReasons.isNotEmpty)
                    Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0x33E53935),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFFFB4AB)),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Icon(Icons.error_outline,
                              color: Color(0xFFFFB4AB), size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'You are not eligible for the Exclusive plan '
                              'based on your profile details. Please update '
                              'your profile if your details have changed.',
                              style: TextStyle(
                                fontSize: 13.5,
                                height: 1.4,
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ExclusiveCriteriaList(
                    ticked: _ticked,
                    unmetReasons: _unmetReasons,
                    onChanged: (Criterion c, bool v) => setState(() => v
                        ? _ticked.add(c.statement)
                        : _ticked.remove(c.statement)),
                  ),
                ],
                const Text(
                  'Eligibility criteria are considered holistically, and '
                  'exceptional candidates may be assessed on a case-by-case '
                  'basis.',
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.45,
                    color: WedlockExclusive.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1, color: Colors.white24),
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  if (!_loading && _loadError == null && !_complete)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text(
                        _unmetReasons.isNotEmpty
                            ? 'Not eligible — ${_unmetReasons.length} criteria not met'
                            : '$_done of ${_needed.length} confirmed',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: _unmetReasons.isNotEmpty
                              ? FontWeight.w600
                              : FontWeight.normal,
                          color: _unmetReasons.isNotEmpty
                              ? const Color(0xFFFFB4AB)
                              : WedlockExclusive.textMuted,
                        ),
                      ),
                    ),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _complete ? _onContinue : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: WedlockExclusive.page,
                        disabledBackgroundColor: Colors.white24,
                        disabledForegroundColor: Colors.white54,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(WedlockShape.button),
                        ),
                      ),
                      child: const Text(
                        'Continue',
                        style: TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.of(context)
                              .pop(ExclusiveEligibilityResult.back),
                          child: const Text(
                            'Back',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Colors.white),
                          ),
                        ),
                      ),
                      Expanded(
                        child: TextButton(
                          onPressed: () => Navigator.of(context)
                              .pop(ExclusiveEligibilityResult.cancel),
                          child: const Text(
                            'Cancel',
                            style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w500,
                                color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
