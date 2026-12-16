import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../resources/fonts/app_fonts.dart';
import '../../resources/colors/app_color.dart';

class ExploreFeatureScreen extends StatelessWidget {
  const ExploreFeatureScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: Colors.white,
            body: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 40),
                  child: Column(
                    children: [
                      const Text(
                        "Explore features",
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 32,
                            fontFamily: FontConstants.fontFamilyProxima,
                            color: AppColor.secondaryColor),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 16, bottom: 16),
                        child: Text(
                          "Full profiles, unlimited messages, video calls",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 16,
                              fontFamily: FontConstants.fontFamilyProxima,
                              color: AppColor.secondaryColor.withOpacity(0.7)),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      Image.asset("assets/images/01-exclusive-matchmaking.jpg"),
                    ],
                  ),
                ),
                const Text("hello"),
              ],
            )));
  }
}

class CustomListTile extends StatelessWidget {
  final String paymentMethod;
  final Widget? icon;

  const CustomListTile({super.key,
    required this.paymentMethod,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CustomListController>(
      init: CustomListController(),
      builder: (controller) {
        return GestureDetector(
          onTap: () => controller.toggleActive(paymentMethod),
          child: Container(
            height: 80,
            decoration: BoxDecoration(
                boxShadow: const [
                  BoxShadow(
                    color: Colors.white,
                    blurRadius: 1,
                    spreadRadius: 0,
                    offset: Offset(0, 1),
                  ),
                ],
                borderRadius: const BorderRadius.all(Radius.circular(5)),
                border: Border.all(
                  color: Colors.grey.shade100,
                  width: 1,
                )),
            margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Center(
              child: ListTile(
                title: Text(
                  paymentMethod,
                  style: TextStyle(
                    color: controller.isActive(paymentMethod)
                        ? Colors.black
                        : Colors.black,
                  ),
                ),
                leading: icon,
                trailing: controller.isActive(paymentMethod)
                    ? const Icon(
                        Icons.check,
                        color: Colors.green,
                      )
                    : null,
              ),
            ),
          ),
        );
      },
    );
  }
}

class CustomListController extends GetxController {
  String? _activePaymentMethod;

  void toggleActive(String paymentMethod) {
    if (_activePaymentMethod == paymentMethod) {
      _activePaymentMethod = null;
    } else {
      _activePaymentMethod = paymentMethod;
    }
    update(); // Refreshes the UI
  }

  bool isActive(String paymentMethod) {
    return _activePaymentMethod == paymentMethod;
  }
}
