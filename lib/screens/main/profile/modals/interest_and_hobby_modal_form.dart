import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../theme/wedlock_theme.dart';
import '../../../controllers/my_details_controller.dart';

/// Same options the user picks from during onboarding (question 11).
const List<String> kInterestOptions = [
  'Sport',
  'Photography',
  'Dancing',
  'Reading',
  'Art',
  'Music',
  'Cooking',
  'Cinema',
  'History',
  'Craft',
  'Pottery',
  'Carpentry',
  'Collecting',
  'Travel',
  'Volunteering',
];

class InterestAndHobbyModalForm extends StatefulWidget {
  const InterestAndHobbyModalForm({super.key, required this.accent});

  final Color accent;

  @override
  State<InterestAndHobbyModalForm> createState() =>
      _InterestAndHobbyModalFormState();
}

class _InterestAndHobbyModalFormState extends State<InterestAndHobbyModalForm> {
  final MyDetailsController _controller = Get.find<MyDetailsController>();
  late final Set<String> _selected;
  late final List<String> _options;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final current =
        _controller.myDetails.value.data?.first.interestAndHobbies ?? [];
    _selected = {...current};
    // Keep any interest saved earlier that is not in today's option list.
    _options = [
      ...kInterestOptions,
      ...current.where((c) => !kInterestOptions.contains(c)),
    ];
  }

  Future<void> _save() async {
    setState(() => _saving = true);
    final ordered = _options.where(_selected.contains).toList();
    final ok = await _controller.updateInterests(ordered);
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final accent = widget.accent;
    return AlertDialog(
      scrollable: true,
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      backgroundColor: AppColor.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      title: Row(
        children: [
          Expanded(
            child: Text(
              'Interests & Hobbies',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: accent,
              ),
            ),
          ),
          IconButton(
            tooltip: AppStrings.cancel,
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Pick what you enjoy. These show on your profile.',
            style: TextStyle(fontSize: 13, color: WedlockLight.textMuted),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final option in _options)
                FilterChip(
                  label: Text(option),
                  selected: _selected.contains(option),
                  showCheckmark: false,
                  onSelected: _saving
                      ? null
                      : (on) => setState(
                          () => on
                              ? _selected.add(option)
                              : _selected.remove(option),
                        ),
                  labelStyle: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: _selected.contains(option)
                        ? Colors.white
                        : WedlockLight.text,
                  ),
                  selectedColor: accent,
                  backgroundColor: const Color(0xFFE9E9EE),
                  side: BorderSide.none,
                  shape: const StadiumBorder(),
                ),
            ],
          ),
        ],
      ),
      actionsPadding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      actions: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(44),
                  side: const BorderSide(color: Colors.grey),
                  foregroundColor: Colors.black,
                ),
                onPressed: _saving ? null : () => Navigator.of(context).pop(),
                child: const Text(AppStrings.cancel),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: accent,
                  minimumSize: const Size.fromHeight(44),
                ),
                onPressed: _saving ? null : _save,
                child: _saving
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text(AppStrings.save),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

void interestAndHobbyModal(BuildContext context, {required Color accent}) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return InterestAndHobbyModalForm(accent: accent);
    },
  );
}
