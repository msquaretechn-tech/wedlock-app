import 'package:wedlock_application/resources/widgets/wedlock_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/routes/routes_name.dart';

class SelectPaymentMethodScreen extends StatelessWidget {
  const SelectPaymentMethodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            centerTitle: true,
            title: const Text("Select payment method",
                style: WedlockAppBar.pageTitle),
            actions:  [
              GestureDetector(
                onTap: (){

                },
                child: const Padding(
                  padding: EdgeInsets.only(right: 8.0),
                  child: Icon(Icons.add,color: Colors.black,),
                ),
              )
            ],
          ),
      body: ListView(
        children: [
          CustomListTile(
            icon: SvgPicture.asset(
              'assets/images/icon_payPal.svg',
            ),
            paymentMethod: 'PayPal',
          ),
          CustomListTile(
            icon: SvgPicture.asset(
              'assets/images/icon_google.svg',
            ),
            paymentMethod: 'Google pay',
          ),
          CustomListTile(
            icon: SvgPicture.asset(
              'assets/images/icon_apple.svg',
            ),
            paymentMethod: 'Apple pay',
          ),

          CustomListTile(
            icon: SizedBox(
              height: 35,
              width: 35,
              child: Image.asset(
                'assets/images/icon_master_card.png',
              ),
            ),
            paymentMethod: '            8987',
          ),
          CustomListTile(
            icon: SizedBox(
              height: 35,
              width: 35,
              child: Image.asset(
                'assets/images/visa.png',
              ),
            ),
            paymentMethod: '           9900',
          ),
          CustomListTile(
            icon:SizedBox(
              height: 35,
              width: 35,
              child: Image.asset(
                'assets/images/american_card.png',
              ),
            ),
            paymentMethod: '          9988',
          ),


          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SizedBox(
              height: 50,
              width: double.infinity, // Full width button
              child: ElevatedButton(
                onPressed: () {

                  Get.toNamed(RouteName.reviewSummaryScreen);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.secondaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Continue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ));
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
              )

            ),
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
