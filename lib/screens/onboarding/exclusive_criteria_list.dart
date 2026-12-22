// The Exclusive criteria checklist, shared by signup (CheckExclusiveScreen)
// and the plan-upgrade check (ExclusiveEligibilitySheet), so the two can
// never show different criteria.

import 'package:flutter/material.dart';
import '../../theme/wedlock_theme.dart';
import 'exclusive_criteria.dart';

/// Every criterion the member has to tick (the ones the app already knows
/// are shown as confirmed and are not in this list).
List<Criterion> get exclusiveCriteriaToTick => kExclusiveCriteria
    .expand((CriterionGroup g) => g.items)
    .where((Criterion c) => !c.alreadyMet)
    .toList();

/// The grouped checklist. [ticked] holds the statements ticked so far.
class ExclusiveCriteriaList extends StatelessWidget {
  const ExclusiveCriteriaList({
    super.key,
    required this.ticked,
    required this.onChanged,
    this.unmetReasons = const <String, String>{},
  });

  final Set<String> ticked;
  final void Function(Criterion criterion, bool value) onChanged;

  /// Optional map of criterion statement -> reason it is not met from the
  /// member's profile. Unmet rows are locked and highlighted as not eligible.
  final Map<String, String> unmetReasons;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        for (final CriterionGroup g in kExclusiveCriteria) ...<Widget>[
          _GroupHeading(g.heading),
          const SizedBox(height: 8),
          Container(
            decoration: BoxDecoration(
              color: WedlockExclusive.surface,
              borderRadius: BorderRadius.circular(WedlockShape.card),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            child: Column(
              children: <Widget>[
                for (final Criterion c in g.items)
                  _CriterionRow(
                    criterion: c,
                    unmetReason: unmetReasons[c.statement],
                    ticked: unmetReasons.containsKey(c.statement)
                        ? false
                        : (c.alreadyMet || ticked.contains(c.statement)),
                    onChanged:
                        (c.alreadyMet || unmetReasons.containsKey(c.statement))
                            ? null
                            : (bool v) => onChanged(c, v),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 20),
        ],
      ],
    );
  }
}

class _GroupHeading extends StatelessWidget {
  const _GroupHeading(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 4),
        child: Text(
          text.toUpperCase(),
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.8,
            color: WedlockExclusive.textMuted,
          ),
        ),
      );
}

class _CriterionRow extends StatelessWidget {
  const _CriterionRow({
    required this.criterion,
    required this.ticked,
    required this.onChanged,
    this.unmetReason,
  });

  final Criterion criterion;
  final bool ticked;
  final ValueChanged<bool>? onChanged;
  final String? unmetReason;

  @override
  Widget build(BuildContext context) {
    final bool isUnmet = unmetReason != null;
    final bool fixed = onChanged == null && !isUnmet;
    final Widget row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          SizedBox(
            width: 26,
            height: 26,
            child: isUnmet
                ? const DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xFFE53935),
                      borderRadius: BorderRadius.all(Radius.circular(6)),
                    ),
                    child: Icon(Icons.close, size: 18, color: Colors.white),
                  )
                : fixed
                    ? const DecoratedBox(
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.all(Radius.circular(6)),
                        ),
                        child: Icon(Icons.check, size: 18, color: Colors.white),
                      )
                    : Checkbox(
                        value: ticked,
                        onChanged: (bool? v) => onChanged!(v ?? false),
                        materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        visualDensity: VisualDensity.compact,
                        side: const BorderSide(color: Colors.white, width: 2),
                        fillColor:
                            const WidgetStatePropertyAll<Color>(Colors.white),
                        checkColor: WedlockExclusive.page,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(6)),
                      ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        criterion.statement,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.35,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          leadingDistribution: TextLeadingDistribution.even,
                        ),
                      ),
                    ),
                    if (fixed)
                      const Padding(
                        padding: EdgeInsets.only(left: 8, top: 3),
                        child: Text(
                          'Confirmed',
                          style: TextStyle(
                            fontSize: 12,
                            color: WedlockExclusive.textMuted,
                          ),
                        ),
                      ),
                    if (isUnmet)
                      const Padding(
                        padding: EdgeInsets.only(left: 8, top: 3),
                        child: Text(
                          'Not eligible',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFFFB4AB),
                          ),
                        ),
                      ),
                  ],
                ),
                if (isUnmet) ...<Widget>[
                  const SizedBox(height: 4),
                  Text(
                    unmetReason!,
                    style: const TextStyle(
                      fontSize: 13,
                      height: 1.4,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFFFB4AB),
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
                if (criterion.note != null) ...<Widget>[
                  const SizedBox(height: 4),
                  Text(
                    criterion.note!,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.4,
                      color: WedlockExclusive.textMuted,
                      leadingDistribution: TextLeadingDistribution.even,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );

    if (isUnmet) {
      return Semantics(
        label: '${criterion.statement} Not eligible. $unmetReason',
        child: row,
      );
    }
    if (fixed) {
      return Semantics(
        label: '${criterion.statement} Already confirmed.',
        child: row,
      );
    }
    return Semantics(
      checked: ticked,
      label: criterion.note == null
          ? criterion.statement
          : '${criterion.statement} ${criterion.note}',
      child: InkWell(onTap: () => onChanged!(!ticked), child: row),
    );
  }
}
