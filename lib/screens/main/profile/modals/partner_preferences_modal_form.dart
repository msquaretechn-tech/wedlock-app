import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../app/app_size_config.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../../resources/widgets/reusable_dropdown_list_widget.dart';
import '../../../controllers/my_details_controller.dart';
import '../../../controllers/userType_Controller.dart';

/// Question ids, matching the onboarding QuestionController.
class PrefQ {
  static const gender = 1;
  static const lookingFor = 2;
  static const weddingGoals = 4;
  static const ageRange = 8;
  static const livingInAustralia = 9;
  static const horoscope = 10;
  static const religionMatters = 11;
}

/// Answer options, the same wording as the onboarding questions.
const Map<int, List<String>> kPreferenceOptions = {
  PrefQ.gender: [
    AppStrings.woman,
    AppStrings.man,
    AppStrings.nonBinary,
    AppStrings.preferNotToSay,
  ],
  PrefQ.lookingFor: ['A woman', 'A man', 'A non-binary partner', 'I am open'],
  PrefQ.weddingGoals: [
    AppStrings.seriousToMarried,
    AppStrings.shouldUnderstand,
    AppStrings.notSure,
  ],
  PrefQ.livingInAustralia: [
    AppStrings.yes,
    AppStrings.no,
    AppStrings.doesNotMatter,
  ],
  PrefQ.horoscope: [
    AppStrings.itsAmust,
    'Nice to have, not essential',
    AppStrings.doesNotMatter,
    AppStrings.preferNotToSay,
  ],
  PrefQ.religionMatters: [
    AppStrings.itsAmust,
    'Nice to have, not essential',
    AppStrings.doesNotMatter,
    AppStrings.preferNotToSay,
  ],
};

final List<String> _ages = [for (var a = 18; a <= 70; a++) '$a'];

class PartnerPreferencesModalForm extends StatefulWidget {
  const PartnerPreferencesModalForm({super.key});

  @override
  State<PartnerPreferencesModalForm> createState() =>
      _PartnerPreferencesModalFormState();
}

class _PartnerPreferencesModalFormState
    extends State<PartnerPreferencesModalForm> {
  final MyDetailsController _controller = Get.put(MyDetailsController());
  final Map<int, RxString> _values = {};
  final RxString _ageFrom = ''.obs;
  final RxString _ageTo = ''.obs;

  @override
  void initState() {
    super.initState();
    final saved = _controller.myDetails.value.data?.first.onboardingAnswers ??
        const <int, String>{};
    for (final id in kPreferenceOptions.keys) {
      _values[id] = (saved[id] ?? '').obs;
    }
    final range = (saved[PrefQ.ageRange] ?? '').split('-');
    if (range.length == 2) {
      _ageFrom.value = range[0].trim();
      _ageTo.value = range[1].trim();
    }
  }

  Future<void> _save() async {
    final answers = <int, String>{
      for (final e in _values.entries)
        if (e.value.value.isNotEmpty) e.key: e.value.value,
    };
    if (_ageFrom.value.isNotEmpty && _ageTo.value.isNotEmpty) {
      var from = int.parse(_ageFrom.value), to = int.parse(_ageTo.value);
      if (from > to) (from, to) = (to, from);
      answers[PrefQ.ageRange] = '$from-$to';
    }
    final ok = await _controller.updatePartnerPreferences(answers);
    if (ok && mounted) Navigator.of(context).pop();
  }

  Widget _label(String text) => Padding(
        padding: const EdgeInsets.only(top: 8.0, bottom: 8),
        child: Text(text, style: getMediumStyle(color: WedlockPalette.gray700)),
      );

  Widget _dropdown(List<String> items, RxString value, String hint) => SizedBox(
        height: 40,
        width: AppSizes.blockSizeHorizontal * 90,
        child: ReusableDropdownListWidget(
          items: items,
          selectedValue: value,
          hintText: hint,
          onChanged: (_) {},
          hintColor: Colors.black38,
          dropDownColor: Colors.black,
          borderColor: Colors.grey,
          iconColor: Colors.grey,
        ),
      );

  Widget _question(String label, int id) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _label(label),
          _dropdown(kPreferenceOptions[id]!, _values[id]!, label),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final UserTypeController userTypeController = Get.put(UserTypeController());
    final Color editColor = userTypeController.userType.value == "Exclusive"
        ? AppColor.primaryColor
        : AppColor.secondaryColor;

    return AlertDialog(
      scrollable: true,
      insetPadding: const EdgeInsets.all(8),
      backgroundColor: AppColor.whiteColor,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Partner Preferences',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: editColor,
                ),
              ),
              GestureDetector(
                  onTap: () => Navigator.of(context).pop(),
                  child: const Icon(Icons.clear))
            ],
          ),
          const SizedBox(height: 10),
          _question('Looking For', PrefQ.lookingFor),
          _label('Age Range'),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ReusableDropdownListWidget(
                    items: _ages,
                    selectedValue: _ageFrom,
                    hintText: 'From',
                    hintColor: Colors.black38,
                    dropDownColor: Colors.black,
                    borderColor: Colors.grey,
                    iconColor: Colors.grey,
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 8),
                child: Text('to'),
              ),
              Expanded(
                child: SizedBox(
                  height: 40,
                  child: ReusableDropdownListWidget(
                    items: _ages,
                    selectedValue: _ageTo,
                    hintText: 'To',
                    hintColor: Colors.black38,
                    dropDownColor: Colors.black,
                    borderColor: Colors.grey,
                    iconColor: Colors.grey,
                  ),
                ),
              ),
            ],
          ),
          _question('Wedding Goals', PrefQ.weddingGoals),
          _question('Gender', PrefQ.gender),
          _question('Living in Australia?', PrefQ.livingInAustralia),
          _question('Horoscope Match', PrefQ.horoscope),
          _question('Caste/Religion Matter?', PrefQ.religionMatters),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              CustomButton(
                fontSize: 12,
                width: AppSizes.blockSizeHorizontal * 40,
                height: 40,
                borderColor: Colors.grey,
                label: AppStrings.cancel,
                onPressed: () => Navigator.pop(context),
                backgroundColor: AppColor.activeColor,
                textColor: AppColor.blackColor,
              ),
              const SizedBox(width: 5),
              Obx(
                () => CustomButton(
                  width: AppSizes.blockSizeHorizontal * 40,
                  fontSize: 12,
                  height: 40,
                  borderColor: editColor,
                  label: AppStrings.save,
                  isLoading: _controller.isLoading.value,
                  onPressed: _save,
                  backgroundColor: editColor,
                  textColor: AppColor.whiteColor,
                ),
              )
            ],
          ),
        ],
      ),
    );
  }
}

void partnerPreferencesModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) => const PartnerPreferencesModalForm(),
  );
}
