import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/data/location_data.dart';
import '../../../resources/data/wedlock_visa_options.dart';
import '../../../resources/widgets/custom_logo_row.dart';
import '../../../resources/widgets/wedlock_footer.dart';
import '../../../resources/widgets/wedlock_footer_buttons.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/style/style.dart';
import '../../../utils/utils.dart';
import '../../controllers/form_controller.dart';
import '../../controllers/userType_Controller.dart';
import 'form_dropdown_list_wiget.dart';
import '../../../resources/widgets/search_selection_sheet.dart';

class LocationDetailsFormScreen extends StatelessWidget {
  const LocationDetailsFormScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final FormsController controller = Get.put(FormsController());
    final FormCityzenController formCityzenController =
        Get.put(FormCityzenController());
    final FormVisaStatusController formVisaStatusController =
        Get.put(FormVisaStatusController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();

    return Obx(() {
      final Color themeColor = userTypeController.userType.value == "Exclusive"
          ? AppColor.primaryColor
          : AppColor.secondaryColor;

      return Scaffold(
        backgroundColor: themeColor,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                      horizontal: kWedlockGutter, vertical: 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                const CustomLogoRow(showBackArrow: false),
                const SizedBox(height: 24),

                // Screen title and subtitle
                Text(
                  "Your location details",
                  style: getBoldStyle24(color: AppColor.whiteColor),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Please provide your current citizenship and location details.",
                  style: TextStyle(
                    color: WedlockPalette.white90,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 32),

                // 1. Citizenship*
                _buildFieldLabel("Citizenship*"),
                const SizedBox(height: 8),
                Obx(() {
                  final String currentVal =
                      formCityzenController.selectedValue.value;
                  return _buildDropdownContainer(
                    hintText: "Citizenship",
                    selectedText: currentVal,
                    onTap: () {
                      _showSearchSelectionSheet(
                        context: context,
                        title: "Citizenship",
                        items: LocationData.citizenships,
                        selectedValue: currentVal,
                        onSelected: (val) {
                          formCityzenController.setSelected(val);
                        },
                      );
                    },
                  );
                }),

                const SizedBox(height: 22),

                // 2. Current location* (Country and State side-by-side)
                _buildFieldLabel("Current location*"),
                const SizedBox(height: 8),
                Row(
                  children: [
                    // Country Dropdown
                    Expanded(
                      child: Obx(() {
                        final String countryVal =
                            controller.selectedCountry.value;
                        return _buildDropdownContainer(
                          hintText: "Country",
                          selectedText: countryVal,
                          onTap: () {
                            _showSearchSelectionSheet(
                              context: context,
                              title: "Select Country",
                              items: LocationData.allCountries,
                              selectedValue: countryVal,
                              onSelected: (val) {
                                controller.setCountry(val);
                              },
                            );
                          },
                        );
                      }),
                    ),
                    const SizedBox(width: 12),
                    // State Dropdown (Dynamic based on selected country)
                    Expanded(
                      child: Obx(() {
                        final String stateVal = controller.selectedState.value;
                        return _buildDropdownContainer(
                          hintText: "State",
                          selectedText: stateVal,
                          onTap: () {
                            if (controller.selectedCountry.value.isEmpty) {
                              Utils.snackBar(
                                "Select Country",
                                "Please select a country first.",
                              );
                              return;
                            }

                            final states = controller.availableStates.isNotEmpty
                                ? controller.availableStates.toList()
                                : LocationData.getStatesForCountry(
                                    controller.selectedCountry.value,
                                  );

                            _showSearchSelectionSheet(
                              context: context,
                              title: "Select State / Province",
                              items: states,
                              selectedValue: stateVal,
                              allowCustomInput: true,
                              onSelected: (val) {
                                controller.setStateValue(val);
                              },
                            );
                          },
                        );
                      }),
                    ),
                  ],
                ),

                // 3. Australian visa status* — hidden for Australian and
                //    New Zealand citizens, who have no visa status.
                Obx(() {
                  if (visaStatusImpliedByCitizenship(
                          formCityzenController.selectedValue.value) !=
                      null) {
                    return const SizedBox.shrink();
                  }
                  final String visaVal =
                      formVisaStatusController.selectedValue.value;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 22),
                      _buildFieldLabel("$kVisaFieldLabel*"),
                      const SizedBox(height: 8),
                      _buildDropdownContainer(
                        hintText: kVisaFieldLabel,
                        selectedText: visaVal,
                        onTap: () {
                          _showSearchSelectionSheet(
                            context: context,
                            title: kVisaFieldHint,
                            items: LocationData.australianVisaStatuses,
                            selectedValue: visaVal,
                            onSelected: (val) {
                              formVisaStatusController.setSelected(val);
                            },
                          );
                        },
                      ),
                    ],
                  );
                }),

                    ],
                  ),
                ),
              ),
              Obx(() {
                return WedlockFooter(
                  child: WedlockFooterButtons(
                    primaryLabel:
                        controller.isLoading.value ? 'Saving...' : 'Continue',
                    onPrimary: controller.isLoading.value
                        ? null
                        : () => controller.addLocationDetails(),
                    onBack: () => Get.back(),
                    surface: themeColor,
                    onSurface: themeColor,
                  ),
                );
              }),
            ],
          ),
        ),
      );
    });
  }

  Widget _buildFieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 14.5,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
    );
  }

  Widget _buildDropdownContainer({
    required String hintText,
    required String selectedText,
    required VoidCallback onTap,
  }) {
    final bool hasSelection = selectedText.isNotEmpty;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: WedlockPalette.blueGray50,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  hasSelection ? selectedText : hintText,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: hasSelection
                        ? WedlockPalette.slate800
                        : WedlockPalette.slate500,
                    fontWeight:
                        hasSelection ? FontWeight.w500 : FontWeight.normal,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                color: WedlockPalette.slate500,
                size: 22,
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showSearchSelectionSheet({
    required BuildContext context,
    required String title,
    required List<String> items,
    required String selectedValue,
    required Function(String) onSelected,
    bool allowCustomInput = false,
  }) {
    showSearchSelectionSheet(
      context: context,
      title: title,
      items: items,
      selectedValue: selectedValue,
      allowCustomInput: allowCustomInput,
      onSelected: onSelected,
    );
  }
}

