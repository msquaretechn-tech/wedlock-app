import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../resources/assets/image_assets.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/style/style.dart';
import '../../../../resources/widgets/custom_button.dart';
import '../../../controllers/my_details_controller.dart';
import '../../../controllers/userType_Controller.dart';

class UploadPhotoModal extends StatelessWidget {
  const UploadPhotoModal({super.key});

  @override
  Widget build(BuildContext context) {
    final MyDetailsController controller = Get.put(MyDetailsController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    Color editColor = userTypeController.userType.value == "Exclusive"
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
          // Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
               Text(
                AppStrings.uploadYourPhoto,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: editColor,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: const Icon(Icons.clear),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text(
            AppStrings.photoSize,
            style: TextStyle(color: Colors.black45),
          ),
          const SizedBox(height: 10),

          // Row to display uploaded images with delete icon
          Obx(() {
            return Row(
              children: [
                ...List.generate(controller.uploadedImages.length, (index) {
                  return Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 10),
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: FileImage(controller.uploadedImages[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Positioned(
                        top: -5,
                        right: -5,
                        child: IconButton(
                          icon: const Icon(Icons.remove_circle,
                              color: Colors.red),
                          onPressed: () {
                            controller.removeImage(index);
                          },
                        ),
                      ),
                    ],
                  );
                }),
              ],
            );
          }),

          const SizedBox(height: 20),

          // Dotted Border for image upload always at the bottom
          Column(
            children: [
              const Padding(
                padding:
                    EdgeInsets.only(left: 30, right: 30, top: 5, bottom: 5),
                child: Text(
                  AppStrings.photoMB,
                  style: TextStyle(color: AppColor.blackColor),
                ),
              ),
              DottedBorder(
             /*   borderType: BorderType.RRect,
                radius: const Radius.circular(10),
                color: Colors.black45,
                strokeWidth: 1,
                dashPattern: const [6, 3],*/
                child: GestureDetector(
                  onTap: () {
                    if (controller.uploadedImages.length < 3) {
                      controller.pickImage();
                    }
                  },
                  child: Container(
                    height: 140,
                    width: 320,
                    color: AppColor.whiteColor,
                    child: Center(
                      child: Column(
                        children: [
                          const SizedBox(height: 30),
                          Center(
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: const BoxDecoration(
                                image: DecorationImage(
                                  image: AssetImage(
                                      ImageAssets.uploadIconWhite),
                                  fit: BoxFit.fill,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            AppStrings.Clicktouploadordraganddrop,
                            style: getBoldStyle16(
                                color: AppColor.blackColor, fontSize: 12),
                          ),
                          Text(
                            AppStrings.photoFormat,
                            style: getBoldStyle16(
                                color: AppColor.blackColor, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Save and Cancel buttons
          Padding(
            padding: const EdgeInsets.only(left: 80, top: 10),
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  CustomButton(
                    fontSize: 12,
                    height: 40,
                    width: 100,
                    borderColor: Colors.grey,
                    label: AppStrings.cancel,
                    onPressed: () {
                      Get.back();
                    },
                    backgroundColor: AppColor.activeColor,
                    textColor: AppColor.blackColor,
                  ),
                  const SizedBox(width: 5),
                  CustomButton(
                    fontSize: 12,
                    height: 40,
                    width: 100,
                    borderColor: editColor,
                    label: AppStrings.save,
                    onPressed: () {
                      controller.updateProfileImage();
                      Navigator.pop(context);
                    },
                    backgroundColor: editColor,
                    textColor: AppColor.whiteColor,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void uploadPhotoModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return const UploadPhotoModal();
    },
  );
}
