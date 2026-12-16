// Wedlock — the "something went wrong" screen.
//
// What is on My Profile today:
//
//   "Something went wrong. Try again, or contact info@wedlock.com.au if it
//    keeps happening."
//   [Try Again]
//
// Six things to improve, in rough order of how much they matter.
//
//   1  It offers the support email before the member has retried once. Most
//      of these failures are a dropped connection that clears on the first
//      retry. Putting an email address in front of someone at that moment
//      invites a support ticket that did not need to exist, and tells them
//      the app expects to stay broken.
//
//   2  "Something went wrong" says nothing. If the phone has no connection,
//      say so — that is a different problem with a different fix, and the
//      app already has connectivity available to it.
//
//   3  There is no heading. Three lines of body text with nothing to land on.
//      Every other state in the app has a heading and a body.
//
//   4  The email is plain text in the middle of a sentence, so a member has
//      to memorise it or take a screenshot. It should be tappable.
//
//   5  "Try Again" is Title Case. Nothing else in the app is.
//
//   6  It is a profile that failed to load — the member's own. Saying
//      nothing has been lost is worth one short sentence.

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'wedlock_empty_state.dart';

const String kSupportEmail = 'info@wedlock.com.au';

/// Shows the right message for the failure, and only offers support once a
/// retry has already failed.
class WedlockErrorState extends StatefulWidget {
  const WedlockErrorState({
    super.key,
    required this.onRetry,
    required this.isOffline,
    this.what = 'your profile',
  });

  /// Runs the load again. Should complete when the attempt finishes.
  final Future<void> Function() onRetry;

  /// True when the device reports no connection.
  final bool isOffline;

  /// What failed, for the heading: 'your profile', 'your messages'.
  final String what;

  @override
  State<WedlockErrorState> createState() => _WedlockErrorStateState();
}

class _WedlockErrorStateState extends State<WedlockErrorState> {
  int _attempts = 0;

  Future<void> _retry() async {
    setState(() => _attempts++);
    await widget.onRetry();
  }

  Future<void> _emailSupport() async {
    final Uri uri = Uri(
      scheme: 'mailto',
      path: kSupportEmail,
      queryParameters: <String, String>{
        'subject': 'Wedlock app — trouble loading ${widget.what}',
      },
    );
    if (await canLaunchUrl(uri)) await launchUrl(uri);
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isOffline) {
      return WedlockEmptyState(
        icon: Icons.wifi_off,
        heading: 'You are offline',
        body: 'Check your connection and try again. '
              'Nothing you have saved has been lost.',
        actionLabel: 'Try again',
        onAction: _retry,
      );
    }

    return WedlockEmptyState(
      icon: Icons.cloud_off,
      heading: 'We could not load ${widget.what}',
      body: 'This is usually temporary. '
            'Nothing you have saved has been lost.',
      actionLabel: 'Try again',
      onAction: _retry,
      // Only after a retry has already failed. Before that, the email is
      // noise, and it tells the member the app expects to stay broken.
      secondaryLabel: _attempts >= 1 ? 'Email $kSupportEmail' : null,
      onSecondary: _attempts >= 1 ? _emailSupport : null,
    );
  }
}

// ---------------------------------------------------------------------------
// Using it on My Profile
// ---------------------------------------------------------------------------
//
//   WedlockErrorState(
//     what: 'your profile',
//     isOffline: _connectivity == ConnectivityResult.none,
//     onRetry: _loadProfile,
//   )
//
// The same widget covers every screen that can fail. Pass a different `what`:
// 'your messages', 'your connections', 'this profile'.
//
// One thing to set in the theme while you are here. The Try Again button on
// this screen is #007EB0, which is the status bar colour, while the active
// item in the bottom navigation is #61457F. Two accent colours on one screen.
// White on #007EB0 measures 4.55:1, which only just clears the 4.5 minimum.
// Use the brand purple and it is 7.88:1 — see WedlockColors.brand in
// 03-design-system.
