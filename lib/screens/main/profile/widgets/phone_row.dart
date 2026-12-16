import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'country_codes.dart';
import '../../../../app/repository/my_details_repository.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/widgets/custom_row_widget.dart';
import '../../../../utils/utils.dart';

/// "Phone" row for Basic & Lifestyle: loads the number with
/// GET /api/v1/profile/contact and saves edits with PUT (no OTP).
class PhoneRow extends StatefulWidget {
  const PhoneRow({super.key});

  @override
  State<PhoneRow> createState() => _PhoneRowState();
}

class _PhoneRowState extends State<PhoneRow> {
  // Field name used in the PUT body. Adjust if the API expects another key.
  static const String _bodyKey = 'contactNumber';

  final _repo = MyDetailsRepository();
  String? _phone;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// Finds the number in whatever shape the response uses.
  String? _extract(dynamic json) {
    if (json is String) return json.isEmpty ? null : json;
    if (json is List && json.isNotEmpty) return _extract(json.first);
    if (json is Map) {
      for (final k in ['phone', 'phoneNumber', 'mobile', 'contact', 'contactNumber']) {
        final v = json[k];
        if (v != null && v.toString().isNotEmpty) return v.toString();
      }
      return _extract(json['data']);
    }
    return null;
  }

  Future<void> _load() async {
    try {
      final res = await _repo.getContact();
      if (mounted) setState(() => _phone = _extract(res));
    } catch (e) {
      debugPrint('PhoneRow load error: $e');
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _edit() async {
    final parts = splitPhone(_phone);
    // Numbers stored without a "+code" start on Australia; user can change it.
    CountryCode country = parts.country ?? kCountryCodes.first;
    final controller = TextEditingController(text: parts.number);
    final value = await showDialog<String>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const Text('Mobile number'),
          content: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              DropdownButtonHideUnderline(
                child: DropdownButton<CountryCode>(
                  value: country,
                  isDense: true,
                  // Closed state shows just flag + code; the open list adds names.
                  selectedItemBuilder: (_) => [
                    for (final c in kCountryCodes) Center(child: Text(c.label)),
                  ],
                  items: [
                    for (final c in kCountryCodes)
                      DropdownMenuItem(
                        value: c,
                        child: Text('${c.flag} ${c.name} (${c.dial})'),
                      ),
                  ],
                  onChanged: (c) => setLocal(() => country = c ?? country),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: controller,
                  keyboardType: TextInputType.phone,
                  autofocus: true,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(15),
                  ],
                  decoration:
                      const InputDecoration(hintText: 'Mobile number'),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Cancel')),
            TextButton(
              onPressed: () {
                // Drop a leading trunk "0" (e.g. 04xx -> 4xx) before joining.
                final national =
                    controller.text.trim().replaceFirst(RegExp(r'^0+'), '');
                Navigator.pop(
                    ctx, national.length < 6 ? '' : '${country.dial}$national');
              },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
    if (value == null) return;
    if (value.isEmpty) {
      Utils.snackBar('Message', 'Enter a valid mobile number');
      return;
    }
    if (value == _phone) return;

    try {
      await _repo.updateContact({_bodyKey: value});
      await _load();
      Utils.snackBar('Message', 'Phone number updated');
    } catch (e) {
      debugPrint('PhoneRow save error: $e');
      Utils.snackBar('Message', 'Could not update phone number');
    }
  }

  String _formatDisplayPhone(String? raw) {
    if (raw == null || raw.isEmpty) return 'Not specified';
    final parts = splitPhone(raw);
    final dial = (parts.country ?? kCountryCodes.first).dial;
    final num = parts.number.replaceFirst(RegExp(r'^0+'), '');
    if (num.isEmpty) return raw;
    return '$dial $num';
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: CustomRowWidget(
        labelText: 'Mobile number',
        widget: GestureDetector(
          onTap: _edit,
          child: Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: WedlockPalette.blue100,
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _loading ? '...' : _formatDisplayPhone(_phone),
                  style: const TextStyle(
                    letterSpacing: 1,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.edit_outlined,
                    size: 16, color: AppColor.primaryColor),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
