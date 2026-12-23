// Wedlock — the bottom navigation bar.
//
// Five destinations, in this order:
//
//     Discover · Connections · Messages · Profile · Plans
//
// Why this order. Left to right it descends by how often a member touches
// it, and it groups the account-level items at the end:
//
//     1-3  the loop        find someone, see who responded, talk to them
//     4    you             your own profile
//     5    your account    what you pay and what you get
//
// Billing is a sub-concern of your account, so it sits further right than
// Profile — people look deeper for it, not sooner. It is also the safest
// item to have last: on iOS the trailing tab is the first to be swallowed
// by the More tab if space runs short, and Plans is the one you would least
// mind losing.
//
// On the label for the last tab, see the note at the bottom of this file —
// "Premium" is the wrong word, and it is not an obvious mistake.

import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum WedlockTab { discover, connections, messages, profile, plans }

class WedlockBottomNav extends StatelessWidget {
  const WedlockBottomNav({
    super.key,
    required this.current,
    required this.onSelect,
    this.unreadMessages = 0,
    this.accent = WedlockLight.brand,
    this.pill = WedlockPalette.navPill,
  });

  final WedlockTab current;
  final ValueChanged<WedlockTab> onSelect;

  /// Shown as a badge on Messages. Messages is the one tab where a member
  /// needs to know something is waiting without opening it.
  final int unreadMessages;

  /// Selected icon/label colour and the pill behind it. MainScreen passes
  /// the plan colour: purple for Exclusive, blue for every other plan.
  final Color accent;
  final Color pill;

  static const Color _inactive = WedlockLight.iconInactive; // 5.8:1 on white

  static const List<(IconData, IconData, String)> _items = [
    (Icons.explore_outlined, Icons.explore, "Discover"),
    (Icons.person_add_alt_outlined, Icons.person_add_alt_1, "Connections"),
    (Icons.chat_bubble_outline, Icons.chat_bubble, "Messages"),
    (Icons.person_outline, Icons.person, "Profile"),
    (Icons.workspace_premium_outlined, Icons.workspace_premium, "Plans"),
  ];

  @override
  Widget build(BuildContext context) {
    // A custom bar instead of NavigationBar: NavigationBar ellipsizes a long
    // label ("Connectio…") and gives no way to fit it. Here each label
    // scales down just enough to fit its slot, and all five share one style.
    // Fixed size: the bar never follows the system font size.
    return MediaQuery.withNoTextScaling(
      child: Material(
        color: Colors.white,
        child: Container(
          decoration: const BoxDecoration(
            border: Border(top: BorderSide(color: WedlockPalette.chipIdle)),
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 68,
              child: Row(
                children: <Widget>[
                  for (int i = 0; i < _items.length; i++)
                    Expanded(child: _item(i)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _item(int i) {
    final WedlockTab tab = WedlockTab.values[i];
    final bool selected = tab == current;
    final (IconData off, IconData on, String label) = _items[i];
    final Color c = selected ? accent : _inactive;
    final int badge = tab == WedlockTab.messages ? unreadMessages : 0;

    Widget icon = Icon(selected ? on : off, color: c, size: 24);
    if (badge > 0) {
      icon = Badge.count(
        count: badge,
        backgroundColor: WedlockLight.badge, // 4.9:1 with white
        textColor: Colors.white,
        child: icon,
      );
    }

    return Semantics(
      button: true,
      selected: selected,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        onTap: () {
          if (!selected) HapticFeedback.selectionClick();
          onSelect(tab);
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 56,
                height: 32,
                decoration: BoxDecoration(
                  color: selected ? pill : Colors.transparent,
                  borderRadius: BorderRadius.circular(16),
                ),
                alignment: Alignment.center,
                child: icon,
              ),
              const SizedBox(height: 4),
              SizedBox(
                height: 16,
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.center,
                  child: Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    style: TextStyle(
                      fontSize: 11,
                      height: 1.0,
                      leadingDistribution: TextLeadingDistribution.even,
                      letterSpacing: -0.2,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                      color: c,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// What moved, and where it went
// ---------------------------------------------------------------------------
//
//   Favourites            -> Discover's existing tab row, beside All and
//                            Matches. It is a filtered view of profiles, not
//                            a place of its own.
//
//   "Discover Matches"    -> "Discover"
//   "My Connections"      -> "Connections"
//   "My Profile"          -> "Profile"      the possessive spends a word on
//                                           something the member knows
//   "Subscription & Billing" -> "Plans"     see below
//
// On a 429px screen, five items give about 86px each. The longest label,
// "Connections", measures about 72px at 11px. It fits with room to spare.
//
// ---------------------------------------------------------------------------
// Why the last tab is NOT called "Premium"
// ---------------------------------------------------------------------------
//
// "Premium" is the obvious one-word label, and it is the wrong one, because
// Premium is already the name of one of your three plans: Standard, Premium,
// Exclusive.
//
// So an Exclusive member — the people paying you the most — would tap a tab
// called "Premium" to manage a plan they are not on. And a Premium member
// would see a tab named after their own tier, which reads as an advert
// rather than as a place to manage anything.
//
// "Plans" is true on all three tiers, is five characters, and does not
// collide with anything. "Membership" also works if you want it warmer.
// "Subscription & Billing" stays as the title of the screen it opens; it is
// only the tab label that needs to be short.
