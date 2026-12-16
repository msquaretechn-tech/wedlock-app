// Wedlock — the Exclusive eligibility criteria, restructured.
//
// The seven criteria are all correct. The problem is how they read: seven
// undifferentiated items, each one a long bold sentence with its qualifier
// crammed into it, so items 4, 5 and 6 run to four bold lines each.
//
// Measured off the screenshots: the text column is 294px, which is about 27
// characters per bold line.
//
// Two changes:
//
//   1  The qualifier moves out of the bold line into the grey note beneath
//      it. "You have a bachelor's degree or above, or equivalent standing
//      such as running your own business." is four bold lines. Split, it is
//      one short statement plus one grey line, and the eye can skim the
//      statement without reading the qualifier at all.
//
//      Bold lines across the whole list drop from 21 to 12.
//
//   2  The seven are grouped into two, because seven flat items is more than
//      anyone scans comfortably, and because they are genuinely two
//      different kinds of thing: facts about the member, and things we will
//      ask them for.
//
// Within each group the order rises — from the easiest thing to be true, to
// the hardest. A member reads down and the bar goes up, which is how an
// eligibility list should feel.

import 'package:flutter/material.dart';

class Criterion {
  const Criterion(this.statement, {this.note, this.alreadyMet = false});

  /// One short bold line. Keep it under about 55 characters.
  /// Anything qualifying it belongs in [note], not here.
  final String statement;

  /// The grey line underneath. Qualifiers, reassurances, exclusions.
  final String? note;

  /// True when the app already knows this and the member has nothing to do.
  /// Shown as satisfied rather than as a box they could untick.
  final bool alreadyMet;
}

class CriterionGroup {
  const CriterionGroup(this.heading, this.items);
  final String heading;
  final List<Criterion> items;
}

const List<CriterionGroup> kExclusiveCriteria = <CriterionGroup>[
  CriterionGroup('About you', <Criterion>[
    Criterion(
      'You are 18 or over.',
      alreadyMet: true,            // the app has the date of birth
    ),
    Criterion(
      'You hold a bachelor’s degree or above.',
      note: 'Or equivalent standing, such as running your own business.',
    ),
    Criterion(
      'You earn A\$100,000 or more.',
      note: 'Or hold assets or business interests of comparable value.',
    ),
    Criterion(
      'You have built, led, or been recognised for something.',
      note: 'In your profession, your business, or your community.',
    ),
  ]),
  CriterionGroup('What we will ask you for', <Criterion>[
    Criterion(
      'You can confirm an email address and mobile number.',
      alreadyMet: true,            // both already confirmed by one-time code
    ),
    Criterion(
      'You can show government-issued photo ID if we ask.',
      note: 'We look at it and record that we have. We do not keep a copy '
            'or the number.',
    ),
    Criterion(
      'You agree to a police check if we ask for one.',
      note: 'Not everyone is asked. Spent convictions are not taken into '
            'account.',
    ),
  ]),
];

/// Everything the member still has to tick.
int get kCriteriaToConfirm => kExclusiveCriteria
    .expand((CriterionGroup g) => g.items)
    .where((Criterion c) => !c.alreadyMet)
    .length;
