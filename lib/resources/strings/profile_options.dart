/// Fixed option lists shared by the profile forms, onboarding and the
/// discover filter, so a filter value always matches a value a profile
/// can hold. Keep these in sync with the web app.
class ProfileOptions {
  ProfileOptions._();

  static const List<String> maritalStatus = [
    'Never Married',
    'Widowed',
    'Divorced',
    'Awaiting Divorce',
    'Other',
  ];

  static const List<String> smokingHabits = [
    'Never smokes',
    'Smokes occasionally',
    'Smokes regularly',
  ];

  /// Saved on the profile as `diet`; sent by the filter as `eatingHabbits`.
  static const List<String> eatingHabits = [
    'Vegetarian',
    'Non Vegetarian',
    'Eggetarian',
  ];

  /// Ethnicity / community. Shared by the filter and both profile forms.
  static const List<String> ethnicity = [
    'African', 'Arab', 'Asian', 'Black', 'Hispanic', 'Latino',
    'Middle Eastern', 'Native American', 'Pacific Islander', 'South Asian',
    'East Asian', 'Southeast Asian', 'Mixed Ethnicity', 'Jewish', 'Romani',
    'Indigenous', 'European', 'Afro-Caribbean', 'Mestizo', 'Berber', 'Maori',
    'Inuit', 'Kurdish', 'Tamil', 'Punjabi', 'Pashtun', 'Brahmin', 'Kshatriya',
    'Vaishya', 'Shudra', 'Dalit', 'Jat', 'Rajput', 'Maratha', 'Gujarati',
    'Sindhi', 'Pathan', 'Yoruba', 'Igbo', 'Zulu', 'Tibetan', 'Baloch',
    'Turkic', 'Persian', 'Afghan', 'Slavic', 'Finnic', 'Baltic', 'Other',
  ];
}
