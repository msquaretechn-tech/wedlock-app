// Wedlock — the empty state for Discover Matches, and everywhere else.
//
// Right now, when there is nothing to show, 72% of the screen is blank white
// with no text at all. That is not only unhelpful, it is ambiguous: loading,
// a failed request and a genuinely empty result all look exactly the same.
// A member cannot tell whether to wait, retry, or change their filters.
//
// So this file covers the three states, not just the empty one.

import 'package:wedlock_application/theme/wedlock_theme.dart';
import 'package:flutter/material.dart';

abstract final class _C {
  static const Color heading = WedlockLight.text;   // 16.96:1 on white
  static const Color body    = WedlockLight.textMuted;   //  5.94:1 on white
  static const Color brand   = WedlockLight.brand;   //  7.88:1 on white
  static const Color halo    = WedlockLight.surfaceTint;   // the icon circle
}

/// A centred message for a screen with nothing on it.
///
/// Put it inside the Expanded that would otherwise hold the list, so it
/// centres in the space between the tabs and the bottom navigation rather
/// than on the whole screen. On the Discover screen that space is 754px tall
/// and its centre is y558.
class WedlockEmptyState extends StatelessWidget {
  const WedlockEmptyState({
    super.key,
    required this.icon,
    required this.heading,
    required this.body,
    this.actionLabel,
    this.onAction,
    this.secondaryLabel,
    this.onSecondary,
    this.onRefresh,
    this.accent,
  });

  final IconData icon;
  final String heading;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;
  final String? secondaryLabel;
  final VoidCallback? onSecondary;

  /// Keeps pull-to-refresh working even when the list is empty, which it
  /// does not if the empty state is a plain Center with nothing scrollable.
  final Future<void> Function()? onRefresh;

  /// Plan colour (purple for Exclusive, blue otherwise). Null = brand.
  final Color? accent;

  @override
  Widget build(BuildContext context) {
    final Color brand = accent ?? _C.brand;
    final Color halo =
        accent == null ? _C.halo : accent!.withValues(alpha: 0.10);
    final Widget content = LayoutBuilder(
      builder: (BuildContext context, BoxConstraints c) => SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: c.maxHeight),
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 96, height: 96,
                    decoration: BoxDecoration(
                        color: halo, shape: BoxShape.circle),
                    child: Icon(icon, size: 40, color: brand),
                  ),
                  const SizedBox(height: 24),
                  Text(heading,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                          fontSize: 20, height: 1.3,
                          fontWeight: FontWeight.w700, color: _C.heading,
                          leadingDistribution: TextLeadingDistribution.even)),
                  const SizedBox(height: 10),
                  ConstrainedBox(
                    // Keeps the sentence to a readable measure instead of
                    // stretching it edge to edge on a wide phone.
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: Text(body,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 16, height: 1.45, color: _C.body,
                            leadingDistribution:
                                TextLeadingDistribution.even)),
                  ),
                  if (actionLabel != null) ...<Widget>[
                    const SizedBox(height: 28),
                    FilledButton(
                      onPressed: onAction,
                      style: FilledButton.styleFrom(
                        backgroundColor: brand,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 52),
                        padding: const EdgeInsets.symmetric(horizontal: 28),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        textStyle: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      child: Text(actionLabel!),
                    ),
                  ],
                  if (secondaryLabel != null) ...<Widget>[
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: onSecondary,
                      style: TextButton.styleFrom(
                        foregroundColor: brand,
                        minimumSize: const Size(0, 48),
                        textStyle: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                      child: Text(secondaryLabel!),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );

    if (onRefresh == null) return content;
    return RefreshIndicator(
        onRefresh: onRefresh!, color: brand, child: content);
  }
}

// ---------------------------------------------------------------------------
// The states this screen actually has
// ---------------------------------------------------------------------------

/// Nothing matched, and the member has filters set.
WedlockEmptyState noProfilesMatchFilters({
  required VoidCallback onAdjustFilters,
  Future<void> Function()? onRefresh,
  Color? accent,
}) =>
    WedlockEmptyState(
      icon: Icons.tune,
      heading: 'No profiles match your filters',
      body: 'Try widening the age range, or looking a little further from '
            'where you are.',
      actionLabel: 'Adjust filters',
      onAction: onAdjustFilters,
      onRefresh: onRefresh,
      accent: accent,
    );

/// Nothing left to show, but the member has already seen what there is.
WedlockEmptyState seenEveryone({
  required VoidCallback onAdjustFilters,
  Future<void> Function()? onRefresh,
  Color? accent,
}) =>
    WedlockEmptyState(
      icon: Icons.check_circle_outline,
      heading: 'You are up to date',
      body: 'You have seen everyone who matches your filters for now. '
            'Widening them is the quickest way to see more people.',
      actionLabel: 'Adjust filters',
      onAction: onAdjustFilters,
      onRefresh: onRefresh,
      accent: accent,
    );

/// The Matches tab, before anything has been returned.
WedlockEmptyState noMatchesYet({
  required VoidCallback onBrowse,
  Future<void> Function()? onRefresh,
  Color? accent,
}) =>
    WedlockEmptyState(
      icon: Icons.favorite_border,
      heading: 'No matches yet',
      body: 'When you send an interest and it is returned, that person '
            'appears here.',
      actionLabel: 'Browse profiles',
      onAction: onBrowse,
      onRefresh: onRefresh,
      accent: accent,
    );

/// The request failed. NOT the same as empty, and must not look the same.
WedlockEmptyState couldNotLoad({required VoidCallback onRetry}) =>
    WedlockEmptyState(
      icon: Icons.wifi_off,
      heading: 'We could not load this',
      body: 'Check your connection and try again.',
      actionLabel: 'Try again',
      onAction: onRetry,
    );


// --- Messages -------------------------------------------------------------

/// The conversation list, before anything has been exchanged.
WedlockEmptyState noMessagesYet({
  required VoidCallback onFindPeople,
  Future<void> Function()? onRefresh,
  Color? accent,
}) =>
    WedlockEmptyState(
      icon: Icons.chat_bubble_outline,
      heading: 'No messages yet',
      body: 'Send an interest to someone you like. When it is returned, you '
            'can message each other here.',
      actionLabel: 'Find people',
      onAction: onFindPeople,
      onRefresh: onRefresh,
      accent: accent,
    );

/// The member has searched their conversations and nothing matched.
/// Note there is no action button: the member already knows what to do, and
/// a button here would just be clutter.
WedlockEmptyState noConversationsMatch(String term) => WedlockEmptyState(
      icon: Icons.search_off,
      heading: 'Nothing matches “$term”',
      body: 'Try a different name.',
    );

/// The conversation list failed to load.
WedlockEmptyState couldNotLoadMessages({required VoidCallback onRetry}) =>
    WedlockEmptyState(
      icon: Icons.wifi_off,
      heading: 'We could not load your messages',
      body: 'Check your connection and try again.',
      actionLabel: 'Try again',
      onAction: onRetry,
    );


// --- Connections ----------------------------------------------------------

/// My Connections. This screen ALREADY has an empty state in the build — it
/// is the only one that does. This replaces it so all three agree, and fixes
/// the three things wrong with it: it is 85px above the centre of the space
/// it sits in, its heading is Title Case while everything around it is
/// sentence case, and it tells the member what the screen is for rather than
/// what to do next.
WedlockEmptyState noConnectionsYet({
  required VoidCallback onFindPeople,
  Future<void> Function()? onRefresh,
  Color? accent,
}) =>
    WedlockEmptyState(
      icon: Icons.people_outline,
      heading: 'No connections yet',
      body: 'When someone returns your interest, they become a connection '
            'and appear here.',
      actionLabel: 'Find people',
      onAction: onFindPeople,
      onRefresh: onRefresh,
      accent: accent,
    );

// ---------------------------------------------------------------------------
// Wiring it into the Discover screen
// ---------------------------------------------------------------------------
//
//   Expanded(
//     child: switch (state) {
//       Loading()  => const Center(child: CircularProgressIndicator(
//                       color: Color(0xFF61457F))),
//       Failed()   => couldNotLoad(onRetry: _load),
//       Loaded(profiles: final p) when p.isEmpty && _filtersAreSet =>
//                     noProfilesMatchFilters(
//                       onAdjustFilters: _openFilters, onRefresh: _load),
//       Loaded(profiles: final p) when p.isEmpty =>
//                     seenEveryone(
//                       onAdjustFilters: _openFilters, onRefresh: _load),
//       Loaded(profiles: final p) => _ProfileList(p),
//     },
//   )
//
// The important part is that loading, failed and empty are three branches.
// Today all three render the same blank white screen.

// --- Favourites -----------------------------------------------------------

/// The Saved chip on Home, before any profile has been starred.
WedlockEmptyState noFavouritesYet({
  required VoidCallback onBrowse,
  Future<void> Function()? onRefresh,
  Color? accent,
}) =>
    WedlockEmptyState(
      icon: Icons.star_border,
      heading: 'Nothing saved yet',
      body: 'Tap the star on a profile to save it here.',
      actionLabel: 'Browse profiles',
      onAction: onBrowse,
      onRefresh: onRefresh,
      accent: accent,
    );
