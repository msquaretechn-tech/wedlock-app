import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:wedlock_application/resources/assets/image_assets.dart';
import 'package:wedlock_application/resources/strings/app_strings.dart';
import '../../../resources/style/style.dart';
import '../../../screens/controllers/discover_controller.dart';
import '../../../screens/main/discover/community_selector.dart';
import '../../../screens/main/discover/eating_habbits_selector.dart';
import '../../../screens/main/discover/ethnicity_selector.dart';
import '../../../screens/main/discover/marital_status_selector.dart';
import '../../../screens/main/discover/radio_button_option_sector.dart';
import '../../../screens/main/discover/religion_selector.dart';
import '../../../screens/main/discover/reusable_discover_dropdown.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../controllers/userType_Controller.dart';
import '../../controllers/dropdown_data_controller.dart';
import '../../../resources/strings/profile_options.dart';
import 'checkbox_option_selector.dart';

// Shown only when the dropdown API has not returned data (offline / error).
const List<String> _fallbackReligions = [
  'Hinduism',
  'Islam',
  'Buddhism',
  'Christianity',
  'Judaism',
];
const List<String> _fallbackQualifications = [
  AppStrings.bachelor,
  AppStrings.master,
  AppStrings.tenth,
  AppStrings.twelveth,
];
const List<String> _fallbackWorkingAs = [
  'Software Professional',
  'Teaching / Academician',
  'Executive',
  'Doctor',
  'Manager',
  'Engineer - Non IT',
  'Chartered Accountant',
  'Consultant',
  'Business Owner / Entrepreneur',
  'Marketing Professional',
  'Administrative Professional',
  'Customer Service',
  'Civil Services / Army / Defense',
  'Lawyer / Legal Professional',
  'BPO / KPO / ITES Professional',
  'Pilot',
  'Mariner / Merchant Navy',
  'Actor / Model / Singer',
  'Air Hostess / Flight Attendant',
  'Journalist',
  'Media Professional',
  'Entertainment Professional',
  'Event Management Professional',
  'Fashion Designer',
  'Interior Designer',
  'Designer (Graphic / Web)',
  'Architect',
  'Hotel / Hospitality Professional',
  'Chef / Cook',
  'Travel Professional',
  'Librarian',
  'Scientist / Researcher',
  'Physicist / Astrologer / Numerologist',
  'Psychologist',
  'Social Worker / NGO',
  'Fitness Professional',
  'Beautician / Cosmetologist',
  'Arts & Craftsman',
  'Agriculture Professional',
  'Police',
  'Clerical Official',
  'Technician',
  'Farming',
  'Retired',
  'Not working',
  'Student',
  'Other',
  'Forward Deployed Engineer (FDE)',
];
const List<String> _fallbackCommunities = [
  'Gujarati',
  'Vaishnav',
  'Brahmin',
  'Patel - Leva',
  'Lohana',
  'Vania',
  'Suthar',
];

/// Builds an "All" tile followed by one tile per option. Uses the API list
/// once it has loaded, otherwise [fallback].
Widget _filterOptions(
  RxList<String> apiOptions,
  List<String> fallback,
  Widget Function(String option) builder,
) {
  return Obx(() => _optionColumn(
        apiOptions.isNotEmpty ? apiOptions.toList() : fallback,
        builder,
      ));
}

// Shared with the profile forms, so filter values always match profile values.
const List<String> _maritalStatusOptions = ProfileOptions.maritalStatus;
const List<String> _eatingHabitOptions = ProfileOptions.eatingHabits;

/// "All" tile followed by one tile per entry of [source].
Widget _optionColumn(
  List<String> source,
  Widget Function(String option) builder, {
  bool includeAll = true,
}) {
  final options = <String>[
    if (includeAll) AppStrings.all,
    ...source
        .where((o) => o.trim().toLowerCase() != AppStrings.all.toLowerCase()),
  ];
  return Column(
      children: [
        for (final option in options)
          Padding(
            padding: const EdgeInsets.only(top: 10, left: 10, right: 10),
            child: Align(
              alignment: Alignment.topLeft,
              child: SizedBox(
                width: AppSizes.blockSizeHorizontal * 80,
                child: ConstrainedBox(
                  // Minimum height, so long API names wrap instead of overflowing.
                  constraints: const BoxConstraints(minHeight: 45),
                  child: builder(option),
                ),
              ),
            ),
          ),
      ],
    );
}

void showDiscoverFilterModal(BuildContext context) {
  AppSizes().init(context);

  final RadioController controller1 = Get.put(RadioController());
  final CheckBoxOptionController controller3 =
      Get.put(CheckBoxOptionController());
  final DiscoverController discoverController = Get.put(DiscoverController());

  final MaritalStatusSelectorController maritalStatusSelectorController =
      Get.put(MaritalStatusSelectorController());
  final CommunitySelectorController Communitycontroller =
      Get.put(CommunitySelectorController());
  final EatingHabitsSelectorController eatingHabitsSelectorController =
      Get.put(EatingHabitsSelectorController());
  final EthnicityController ethnicityController =
      Get.put(EthnicityController());
  final ReligionSelectorController religionController =
      Get.put(ReligionSelectorController());
  final UserTypeController userTypeController = Get.put(UserTypeController());
  final DropdownDataController dropdown = DropdownDataController.instance;
  if (dropdown.religionList.isEmpty ||
      dropdown.qualificationList.isEmpty ||
      dropdown.occupationList.isEmpty ||
      dropdown.communityList.isEmpty) {
    dropdown.fetchAllDropdowns();
  }
  Color editColor = userTypeController.userType.value == "Exclusive"
      ? AppColor.primaryColor
      : AppColor.secondaryColor;

  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.all(0),
          backgroundColor: AppColor.whiteColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: SizedBox(
            width: AppSizes.screenWidth,
            child: Column(children: [Expanded(child: ListView(children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: Colors.grey, // Set the border color
                        width: 1, // Set the border width
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: const Icon(Icons.tune_rounded, color: Colors.black54),
                    ),
                  ),
                  InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        Navigator.of(context).pop();
                      },
                      child: const Padding(padding: EdgeInsets.all(11), child: Icon(
                        Icons.clear,
                        size: 26,
                        color: Colors.grey,
                      )))
                ],
              ),
              const Padding(
                  padding: EdgeInsets.only(top: 10),
                  child: Text(
                   AppStrings.filterText,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  )),
              Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    AppStrings.filterTextSubheading,
                    style: getMediumStyleProxima16(color: Colors.black54),
                  )),

              const SizedBox(
                height: 20,
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 0, right: 0, top: 20, bottom: 8),
                child: Text(
                  AppStrings.age,
                  style: getMediumStyle(
                      color:editColor.withOpacity(1),
                      fontSize: 15),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(0),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      SizedBox(
                          height: 40,
                          width: AppSizes.blockSizeHorizontal * 42,
                          child: ReusableDiscoverDropdown(
                            items: discoverController.fromAgeList,
                            selectedValue: discoverController.selectedFromAge,
                            hintText: "Min age",
                            onChanged: (value) {
                              discoverController
                                  .setSelectedFromAge(value ?? '');
                            },
                            hintColor: Colors.black54,
                            dropDownColor: Colors.black,
                            borderColor: Colors.grey,
                            iconColor: Colors.grey,
                          )),
                      SizedBox(
                          height: 40,
                          width: AppSizes.blockSizeHorizontal * 42,
                          child: ReusableDiscoverDropdown(
                            items: discoverController.toAgeList,
                            selectedValue: discoverController.selectedToAge,
                            hintText: "Max age",
                            onChanged: (value) {
                              discoverController.setSelectedToAge(value ?? '');
                            },
                            hintColor: Colors.black54,
                            dropDownColor: Colors.black,
                            borderColor: Colors.grey,
                            iconColor: Colors.grey,
                          )),
                    ],
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 0, right: 0, top: 20, bottom: 8),
                child: Text(
                  AppStrings.height,
                  style: getMediumStyle(
                      color: editColor.withOpacity(1),
                      fontSize: 15),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(0),
                child: Center(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      SizedBox(
                        height: 40,
                        width: AppSizes.blockSizeHorizontal * 42,
                        child: ReusableDiscoverDropdown(
                          items: discoverController.fromHeightList,
                          selectedValue: discoverController.selectedFromHeight,
                          hintText: "Min height",
                          onChanged: (value) {
                            discoverController
                                .setSelectedFromHeight(value ?? '');
                          },
                          hintColor: Colors.black54,
                          dropDownColor: Colors.black,
                          borderColor: Colors.grey,
                          iconColor: Colors.grey,
                        ),
                      ),
                      SizedBox(
                        height: 40,
                        width: AppSizes.blockSizeHorizontal * 42,
                        child: ReusableDiscoverDropdown(
                          items: discoverController.toHeightList,
                          selectedValue: discoverController.selectedToHeight,
                          hintText: "Max height",
                          onChanged: (value) {
                            discoverController.setSelectedToHeight(value ?? '');
                          },
                          hintColor: Colors.black54,
                          dropDownColor: Colors.black,
                          borderColor: Colors.grey,
                          iconColor: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.only(left: 0, right: 0, top: 20, bottom: 8),
                child: Text(
                  AppStrings.incomeText,
                  style: getMediumStyle(
                      color: editColor.withOpacity(1),
                      fontSize: 15),
                ),
              ),
              SizedBox(
                  height: 40,
                  width: double.infinity,
                  child: ReusableDiscoverDropdown(
                    items: discoverController.incomeList,
                    selectedValue: discoverController.selectedIncome,
                    hintText: AppStrings.select,
                    onChanged: (value) {
                      discoverController.setSelectedIncome(value ?? '');
                    },
                    hintColor: Colors.black54,
                    dropDownColor: Colors.black,
                    borderColor: Colors.grey,
                    iconColor: Colors.grey,
                  )),
              const SizedBox(
                height: 10,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        AppStrings.hasChildren,
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _optionColumn(
                          const [
                            AppStrings.iDontMind,
                            AppStrings.noMatchesHaveChildren,
                            AppStrings.iDontMindAsLong,
                            AppStrings.yesMatchesShouldHaveChild,
                          ],
                          (option) => RadioButtonOptionSector(
                            heading: option,
                            section: AppStrings.hasChild,
                          ),
                          includeAll: false,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 10,
              ),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        AppStrings.religion,
                        style: getMediumStyle(
                          color:editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _filterOptions(
                          dropdown.religionList,
                          _fallbackReligions,
                          (option) => ReligionSelector(heading: option),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              //Ethnicity section
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        "Ethnicity",
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _optionColumn(
                          ProfileOptions.ethnicity,
                          (option) => EthnicitySelector(heading: option),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              //Qualification section
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        AppStrings.highestQualification,
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _filterOptions(
                          dropdown.qualificationList,
                          _fallbackQualifications,
                          (option) => CheckBoxOptionSelector(
                            heading: option,
                            section: AppStrings.qualification,
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              //Smoking habbits section section
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        "Smoking habits",
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _optionColumn(
                          ProfileOptions.smokingHabits,
                          (option) => CheckBoxOptionSelector(
                            heading: option,
                            section: AppStrings.smokingHabits,
                          ),
                          includeAll: false,
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              // working with section
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        "Working As",
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _filterOptions(
                          dropdown.occupationList,
                          _fallbackWorkingAs,
                          (option) => CheckBoxOptionSelector(
                            heading: option,
                            section: AppStrings.workingWith,
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              // Marital status section
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        "Marital status",
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _optionColumn(
                          _maritalStatusOptions,
                          (option) => MaritalStatusSelector(heading: option),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              // Eating Habbitssection
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        "Eating Habbits",
                        style: getMediumStyle(
                          color:editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _optionColumn(
                          _eatingHabitOptions,
                          (option) => EatingHabbitsSelector(heading: option),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              // Community
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: WedlockPalette.purple50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: ExpansionTile(
                      initiallyExpanded: true,
                      shape: const Border(),
                      title: Text(
                        "Community",
                        style: getMediumStyle(
                          color: editColor.withOpacity(1),
                          fontSize: 15,
                        ),
                      ),
                      children: [
                        _filterOptions(
                          dropdown.communityList,
                          _fallbackCommunities,
                          (option) => CommunitySelector(heading: option),
                        ),
                        const SizedBox(height: 20),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),
            ])),
            const Divider(height: 1),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                child: CustomButton(
                  fontSize: 12,
                  height: 44,
                  width: double.infinity,
                borderColor: editColor,
                label: AppStrings.findMember,
                onPressed: () {
                  discoverController.getFilterProfile();
                  Navigator.of(context).pop();
                },
                backgroundColor: editColor,
                textColor: AppColor.whiteColor,
              ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: CustomButton(
                  fontSize: 12,
                  height: 44,
                  width: double.infinity,
                borderColor: Colors.grey,
                label: AppStrings.cancel,
                onPressed: () async {
                  await discoverController.clearFilterProfile();
                  discoverController.resetFilterSelections();
                  Navigator.of(context).pop();
                  _disposeFilterControllers();
                },
                backgroundColor: AppColor.whiteColor,
                textColor: AppColor.blackColor,
              ),
              ),
            ]),
            const SizedBox(height: 10),
            ]),
          ),
        );
      });
}

/// Drops the per-selector controllers once the dialog has closed, so the next
/// open builds them fresh from SharedPreferences (cleared on Cancel) instead of
/// showing stale ticks.
void _disposeFilterControllers() {
  Future.delayed(const Duration(milliseconds: 600), () {
    Get.delete<RadioController>(force: true);
    Get.delete<CheckBoxOptionController>(force: true);
    Get.delete<MaritalStatusSelectorController>(force: true);
    Get.delete<CommunitySelectorController>(force: true);
    Get.delete<EatingHabitsSelectorController>(force: true);
    Get.delete<EthnicityController>(force: true);
    Get.delete<ReligionSelectorController>(force: true);
  });
}
