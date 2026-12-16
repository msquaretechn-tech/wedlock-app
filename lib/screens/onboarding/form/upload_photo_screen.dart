
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../app/app_size_config.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/strings/app_strings.dart';
import '../../../resources/widgets/custom_button.dart';
import '../../../resources/widgets/custom_logo_row.dart';
import '../../../resources/widgets/upload_box.dart';
import '../../../resources/style/style.dart';
import '../../controllers/form_controller.dart';
import '../../controllers/userType_Controller.dart';

class UploadPhotoScreen extends StatelessWidget {
  const UploadPhotoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);
    final FormsController controller = Get.put(FormsController());
    final UserTypeController userTypeController = Get.put(UserTypeController());
    userTypeController.loadUserType();
    return SafeArea(
      child: Obx((){
        return Scaffold(
          backgroundColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(8.0),
                    children: [
                      Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const CustomLogoRow(showBackArrow: false),
                          const SizedBox(height: 20,),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              AppStrings.Uploadyourphoto,
                              style: getBoldStyle24(color: AppColor.whiteColor),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Text(
                              AppStrings.photoSize,
                              style: getRegularStyle16(color: AppColor.whiteColor),
                            ),
                          ),
                          const SizedBox(height: 10),
                        ],
                      ),
                      Obx(() {
                        return controller.images.isEmpty
                            ? const SizedBox(
                          height: 1,
                          child: Center(
                            child: Text(
                              "",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        )
                            : SizedBox(
                          height: 70,
                          child: GridView.builder(
                            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 4,
                              crossAxisSpacing: 0,
                              mainAxisSpacing: 1,
                            ),
                            itemCount: controller.images.length,
                            itemBuilder: (context, index) {
                              return Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 30,
                                    backgroundImage: FileImage(controller.images[index]),
                                    backgroundColor: Colors.transparent,
                                  ),
                                  Positioned(
                                    top: 0,
                                    right: 20,
                                    child: GestureDetector(
                                      onTap: () {
                                        controller.removeImage(index);
                                      },
                                      child: const CircleAvatar(
                                        radius: 12,
                                        backgroundColor: Colors.red,
                                        child: Icon(
                                          Icons.close,
                                          size: 16,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        );
                      }),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 10),
                            child: Text(
                              'Upload up to 3 photos, 15 MB each.',
                              textAlign: TextAlign.center,
                              style: TextStyle(color: AppColor.whiteColor),
                            ),
                          ),
                          UploadBox(
                            onTap: () => controller.pickImage(),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top:8.0,left: 16,right: 16,bottom: 30),
                  child: Row(
                    children: [
                      Expanded(
                        child: CustomButton(
                          label: AppStrings.back,
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          backgroundColor: Colors.transparent,
                          borderColor: AppColor.whiteColor,
                          textColor: AppColor.whiteColor,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Obx(() => CustomButton(
                          label: AppStrings.continuee,
                          onPressed: () {
                            controller.createAndUpdateProfile();
                          },
                          isLoading: controller.isLoading.value,
                          backgroundColor: AppColor.activeColor,
                          textColor: userTypeController.userType =="Exclusive"?AppColor.primaryColor: AppColor.secondaryColor,
                        )),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
