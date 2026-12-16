import 'package:wedlock_application/resources/widgets/wedlock_app_bar.dart';
import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../resources/colors/app_color.dart';
import '../../../resources/routes/routes_name.dart';

import '../../../app/app_size_config.dart';

class ReviewSummaryScreen extends StatelessWidget {
  const ReviewSummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    AppSizes().init(context);

    return SafeArea(
        child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              title: const Text(
                "Review summary",
                style: WedlockAppBar.pageTitle,
              ),
            ),
            body: ListView(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                      width: AppSizes.screenWidth,
                      height: AppSizes.blockSizeVertical*80,
                      decoration: const BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          color: Color(0xff171a1f1f)),
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 30,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              const Text(
                                'Wedlock',
                                style: TextStyle(
                                    fontWeight: FontWeight.w300, fontSize: 17),
                              ),
                              const SizedBox(
                                width: 10,
                              ),
                              SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: () {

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
                            ],
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          const Center(
                            child: Text.rich(TextSpan(
                                text: "₹ 9.99",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 27,
                                  color: AppColor.blackColor,
                                ),
                                children: <InlineSpan>[
                                  TextSpan(
                                    text: '/Per Month',
                                    style: TextStyle(
                                        fontSize: 15, fontWeight: FontWeight.bold),
                                  )
                                ])),
                          ),
                          const SizedBox(height: 20,),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "All Free Membership Features",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "Send unlimited messages",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "See Who Likes Your Profile",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "Access to Read Receipts",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "Undo last action",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "Advanced search filters",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "Priority in searches",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Padding(
                            padding: EdgeInsets.only(left: 16, right: 16, top: 15),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Icon(Icons.check, color: Colors.black),
                                SizedBox(width: 20),
                                Flexible(
                                  child: Text(
                                    "In-App Customer Support",style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                      color: WedlockPalette.ink
                                  ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )),
                ),
                const SizedBox(height: 10),
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    "Selected payment method",style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: WedlockPalette.ink
                  ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Container(
                    height: 60,
                    decoration: BoxDecoration(
                          borderRadius: const BorderRadius.all(Radius.circular(10)),
                          color: AppColor.whiteColor,
                      border: Border.all(
                        width: 1,
                        color: Colors.grey
                      )

                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: <Widget>[
                        SizedBox(
                          height: 35,
                          width: 35,
                          child: Image.asset(
                            'assets/images/icon_master_card.png',
                          ),
                        ),
                        const Flexible(
                          child: Text(
                            "4679",style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: WedlockPalette.ink
                          ),
                          ),
                        ),
                        const Text("Change",style: TextStyle(
                          color: AppColor.secondaryColor,
                          fontWeight: FontWeight.w300,

                        ),)
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20,),
                Padding(
                  padding: const EdgeInsets.only(left: 16,right: 16),
                  child: SizedBox(
                    height: 50,
                    width: double.infinity, // Full width button
                    child: ElevatedButton(
                      onPressed: () {

                        Get.toNamed(RouteName.congratulationScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColor.secondaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Confirm Payment - 9.99',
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
                const SizedBox(height: 20,)

              ],
            )
        )
    );
  }
}
