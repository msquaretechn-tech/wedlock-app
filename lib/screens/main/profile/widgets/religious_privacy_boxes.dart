import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../controllers/my_details_controller.dart';

const _red = Color(0xFFD92D20);
const _redText = Color(0xFFB42318);

/// Bottom of the Religious Background section: a "Sensitive Information"
/// box that clears the sensitive fields, and the advertising consent box.
class ReligiousPrivacyBoxes extends StatelessWidget {
  const ReligiousPrivacyBoxes({super.key});

  Future<void> _confirmRemove(BuildContext context) async {
    final controller = Get.find<MyDetailsController>();
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove sensitive information?'),
        content: const Text(
          'This clears your Religion, Community, Ethnicity, Nationality and '
          'Mother Tongue from your profile. Matches based on them may change. '
          'You can add them again later.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: _red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
    if (yes == true) await controller.removeSensitiveInformation();
  }

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<MyDetailsController>();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFEF3F2),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFFECDCA)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Sensitive Information',
                  style: TextStyle(
                      fontSize: 15, fontWeight: FontWeight.w700, color: _redText),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Clears your Religion, Community, Ethnicity, Nationality & '
                  'Mother Tongue from your profile.',
                  style: TextStyle(
                      fontSize: 13, fontWeight: FontWeight.w500, color: _redText),
                ),
                const SizedBox(height: 12),
                Obx(() => FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: _red,
                        minimumSize: const Size(0, 44),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: controller.isLoading.value
                          ? null
                          : () => _confirmRemove(context),
                      child: const Text('Remove Sensitive Information',
                          style: TextStyle(fontWeight: FontWeight.w600)),
                    )),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const _AdvertisingConsentBox(),
        ],
      ),
    );
  }
}

/// Uses the same 'advertising_consent' preference that onboarding saves.
class _AdvertisingConsentBox extends StatefulWidget {
  const _AdvertisingConsentBox();

  @override
  State<_AdvertisingConsentBox> createState() => _AdvertisingConsentBoxState();
}

class _AdvertisingConsentBoxState extends State<_AdvertisingConsentBox> {
  static const _key = 'advertising_consent';
  bool _agreed = false;

  @override
  void initState() {
    super.initState();
    SharedPreferences.getInstance().then((p) {
      if (mounted) setState(() => _agreed = p.getBool(_key) ?? false);
    });
  }

  Future<void> _set(bool value) async {
    setState(() => _agreed = value);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_key, value);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: const Color(0xFFE4E7EC)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Advertising & Marketing',
            style: TextStyle(
                fontSize: 15, fontWeight: FontWeight.w700, color: Colors.black),
          ),
          const SizedBox(height: 4),
          const Text(
            'Separate from terms. You can change or withdraw this permission at any time.',
            style: TextStyle(fontSize: 13, color: Color(0xFF475467)),
          ),
          const SizedBox(height: 8),
          InkWell(
            onTap: () => _set(!_agreed),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 24,
                  height: 24,
                  child: Checkbox(
                    value: _agreed,
                    onChanged: (v) => _set(v ?? false),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: 10),
                const Expanded(
                  child: Text(
                    'Wedlock may use my profile photo and story in its own '
                    'advertising. I can withdraw this at any time.',
                    style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.black),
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
