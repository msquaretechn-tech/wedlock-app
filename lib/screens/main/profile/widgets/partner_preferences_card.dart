import 'package:flutter/material.dart';
import 'profile_detail_row.dart';
import '../modals/partner_preferences_modal_form.dart';
import 'profile_section_header.dart';

/// "Partner Preferences" card on the user's own Profile, built from the
/// answers given in the onboarding questions. One label → value row per item, like the other sections.
class PartnerPreferencesCard extends StatelessWidget {
  const PartnerPreferencesCard({
    super.key,
    required this.answers,
    required this.accent,
  });

  /// Onboarding answers keyed by questionId.
  final Map<int, String> answers;
  final Color accent;

  static const List<(String, int)> _rows = [
    ('Looking For', 2),
    ('Age Range', 8),
    ('Wedding Goals', 4),
    ('Gender', 1),
    ('Age', 7),
    ('Living in Australia?', 9),
    ('Horoscope Match', 10),
    ('Caste/Religion Matter?', 11),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      // Same header as the other Profile sections: title, toggle, chevron.
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        title: ProfileSectionHeader(
          title: 'Partner Preferences',
          accent: accent,
          onEdit: () => partnerPreferencesModal(context),
        ),
        children: [
          const Divider(thickness: 1),
          for (final (i, (label, id)) in _rows.indexed)
            ProfileDetailRow(
              label: label,
              value: answers[id],
              accent: accent,
              tone: i,
            ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }
}
