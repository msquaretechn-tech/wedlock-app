// Wedlock — one header for every tab screen.
//
// Measured across the four tab screens you sent:
//
//   screen        title cap   ≈ font   left margin   header   avatar
//   ------------------------------------------------------------------
//   Discover         13.0       18          20         65      right
//   Connections      15.6       22          27         65      right
//   Messages         19.0       27          99         65      LEFT
//   Profile          19.9       28          26         54      none
//
// Four screens, four title sizes — a 53% spread in cap height. Three left
// margins. Two header heights. And Messages puts the account avatar on the
// left while the other two put it on the right.
//
// The titles are also longer than they need to be, and that is WHY Discover
// is set at 18px: "Discover Matches" does not fit at 28 next to a count and
// three icons, so somebody shrank the type instead of shortening the words.
// Shorten the words and every screen fits at one size.
//
//   "Discover Matches"       ->  "Discover"
//   "My Connections"         ->  "Connections"
//   "Messages"               ->  "Messages"
//   "My Profile"             ->  "Profile"
//   "Subscription & Billing" ->  "Plans"
//
// Those are the bottom-tab labels from 19-bottom-navigation. A member taps
// "Connections" and lands on a screen headed "Connections". Today they tap
// an unlabelled icon and land on "My Connections", and the two never confirm
// each other.

import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'package:flutter/material.dart';

class WedlockAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WedlockAppBar({
    super.key,
    required this.title,
    this.count,
    this.actions = const <Widget>[],
    this.avatar,
    this.showBack = false,
  });

  /// One or two words. The same word as the tab that opens this screen.
  final String title;

  /// Shown beside the title. Null, or zero, shows nothing — "(0)" draws
  /// attention to having none, which is the opposite of what it should do.
  final int? count;

  /// Icon buttons, right of the title and left of the avatar.
  final List<Widget> actions;

  /// The account avatar. ALWAYS on the right. Messages currently puts it on
  /// the left, which is the only screen that does.
  final Widget? avatar;

  /// Pushed screens (no tab bar) show a back arrow so the member is not
  /// left with only the system gesture.
  final bool showBack;

  static const double kHeight = 64;
  static const double kGutter = 20;
  static const double kTitleSize = 20;

  /// Title of every inner (pushed) page — Notifications, Review summary,
  /// payment pages, web pages. One style so no page is bigger or smaller.
  static const TextStyle pageTitle = TextStyle(
    fontSize: 17,
    height: 22 / 17,
    fontWeight: FontWeight.w600,
    color: WedlockLight.text,
  );

  @override
  Size get preferredSize => const Size.fromHeight(kHeight);

  @override
  Widget build(BuildContext context) {
    // The header has a fixed height and a fixed-size title, so it never follows
    // the system font size — otherwise "Discover" collapses to "Dis...".
    return MediaQuery.withNoTextScaling(
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: kHeight,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: kGutter),
            child: Row(
              children: <Widget>[
                if (showBack) ...<Widget>[
                  IconButton(
                    onPressed: () => Navigator.of(context).maybePop(),
                    tooltip: 'Back',
                    constraints:
                        const BoxConstraints(minWidth: 44, minHeight: 44),
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.arrow_back,
                        size: 24, color: WedlockLight.text),
                  ),
                  const SizedBox(width: 4),
                ],
                // Title + count take ALL the free width. (Previously the title
                // was Flexible next to a Spacer, and the two split the free
                // space 50/50 — so "Discover" got half of it and became "Dis…".)
                Expanded(
                  child: Row(
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                          // ONE size on every tab. No FittedBox: it shrank Discover
                          // (the screen with the most icons) and made it look smaller
                          // than the other four. 24 fits "Discover" + count + two
                          // icons + avatar on a 360dp phone.
                          style: const TextStyle(
                            fontSize: kTitleSize,
                            height: 26 / kTitleSize,
                            fontWeight: FontWeight.w600,
                            // Not pure black. All four screens use #000000 today and
                            // nothing else in the app does.
                            color: WedlockLight.text,
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ),
                      if (count != null && count! > 0) ...<Widget>[
                        const SizedBox(width: 8),
                        Text(
                          '$count',
                          style: const TextStyle(
                            fontSize: 15,
                            height: 1.0,
                            fontWeight: FontWeight.w600,
                            color: WedlockLight.textMuted, // 5.94:1 on white
                            leadingDistribution: TextLeadingDistribution.even,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                ...actions,
                if (avatar != null) ...<Widget>[
                  const SizedBox(width: 6),
                  avatar!,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// The icon buttons in the header. 44px targets, one colour, one size.
class WedlockAppBarAction extends StatelessWidget {
  const WedlockAppBarAction({
    super.key,
    required this.icon,
    required this.onTap,
    required this.semanticLabel,
    this.badge = 0,
  });

  final IconData icon;
  final VoidCallback onTap;
  final String semanticLabel;
  final int badge;

  @override
  Widget build(BuildContext context) {
    final Widget child = Icon(icon, size: 24, color: WedlockLight.text);
    return IconButton(
      onPressed: onTap,
      tooltip: semanticLabel,
      constraints: const BoxConstraints(minWidth: 44, minHeight: 44),
      padding: EdgeInsets.zero,
      icon: badge > 0
          ? Badge.count(
              count: badge,
              backgroundColor: WedlockLight.badge,
              textColor: Colors.white,
              child: child,
            )
          : child,
    );
  }
}

// ---------------------------------------------------------------------------
// The four screens
// ---------------------------------------------------------------------------
//
//   Scaffold(
//     appBar: WedlockAppBar(
//       title: 'Discover',
//       count: _resultCount,
//       actions: [
//         WedlockAppBarAction(icon: Icons.notifications_none,
//             onTap: _openAlerts, semanticLabel: 'Notifications', badge: 2),
//         WedlockAppBarAction(icon: Icons.tune,
//             onTap: _openFilters, semanticLabel: 'Filters'),
//       ],
//       avatar: const AccountAvatar(),
//     ),
//     ...
//   )
//
//   'Connections'  same shape
//   'Messages'     avatar moves from the left to the right; actions are the
//                  add and search buttons
//   'Profile'      actions is the settings gear; no avatar, since the screen
//                  IS the account
//   'Plans'        no actions and no avatar, for the same reason. If it
//                  needs one, a help icon that opens your billing FAQ
//
// Widths at 28px on a 429px screen, with the gutter and the actions each
// screen carries:
//
//   Discover      ~179px title + 20 + 152 + 20 = 371    fits
//   Connections   ~207px title + 20 + 152 + 20 = 399    fits
//   Messages      ~148px title + 20 + 132 + 20 = 320    fits
//   Profile       ~138px title + 20 +  44 + 20 = 222    fits
//   Plans         ~ 80px title + 20 +   0 + 20 = 120    fits
//
// Connections is the tightest and still has 30px spare.
//
// If a longer title is ever needed, shorten the title — do not reduce the
// font size for one screen, which is how the app arrived at four different
// sizes in the first place.
//
// NOTE ON THE FIFTH SCREEN. I have not seen a screenshot of Subscription &
// Billing, so its row above is a specification rather than a correction. If
// it currently has its own title size, margin or header height, this
// component replaces them like the other four. Send me a screenshot and I
// will measure it against the other four the same way.
