import 'package:flutter/material.dart';
import '../../../../theme/wedlock_theme.dart';
import '../modals/interest_and_hobby_modal_form.dart';
import 'profile_section_header.dart';

/// "Interests & Hobbies" card on the user's own Profile. Shows the saved
/// interests as chips, or an invitation to add some when there are none.
class MyInterestsCard extends StatelessWidget {
  const MyInterestsCard({
    super.key,
    required this.interests,
    required this.accent,
  });

  final List<String> interests;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final hasAny = interests.isNotEmpty;
    void openEditor() => interestAndHobbyModal(context, accent: accent);

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(5),
      ),
      child: ExpansionTile(
        initiallyExpanded: true,
        shape: const Border(),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        title: ProfileSectionHeader(
          title: 'Interests & Hobbies',
          accent: accent,
          onEdit: openEditor,
        ),
        children: [
          const Divider(thickness: 1),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: hasAny
                ? Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final interest in interests)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE9E9EE),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            interest,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: WedlockLight.text,
                            ),
                          ),
                        ),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Add a few interests so matches know what you enjoy.',
                        style: TextStyle(
                            fontSize: 13, color: WedlockLight.textMuted),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: openEditor,
                        icon: Icon(Icons.add, color: accent, size: 18),
                        label: Text('Add interests',
                            style: TextStyle(color: accent)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: accent),
                          shape: const StadiumBorder(),
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
