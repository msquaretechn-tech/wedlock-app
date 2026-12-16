import 'package:wedlock_application/resources/colors/wedlock_palette.dart';
import 'package:flutter/material.dart';
import '../../app/app_size_config.dart';
import '../../resources/colors/app_color.dart';
import '../../resources/widgets/custom_button_with%20_icon.dart';
import '../../resources/strings/app_strings.dart';

void showExclusiveModal(BuildContext context) {
  AppSizes().init(context);
  showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.all(10),
          backgroundColor: AppColor.primaryColor,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          content: SizedBox(
            height: AppSizes.blockSizeHorizontal*117,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 3,),
                Padding(
                  padding: const EdgeInsets.only(left: 40.0),
                  child: Row(
                    children: [
                      const Text(
                        AppStrings.exclusive,
                        style: TextStyle(
                            fontSize: 20,
                            color: AppColor.whiteColor,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(
                        width: AppSizes.blockSizeHorizontal*40,
                      ),
                      InkWell(
                          onTap: () {
                            Navigator.of(context).pop();
                          },
                          child: const Icon(Icons.clear,color: AppColor.whiteColor,)
                      )
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.circle_outlined,
                        color: AppColor.whiteColor,
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Padding(
                              padding: EdgeInsets.only(top: 0, left: 10),
                              child: Text.rich(TextSpan(
                                  text: "A\$ 29.99",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                    color: AppColor.whiteColor,
                                  ),
                                  children: <InlineSpan>[
                                    TextSpan(
                                      text: '/Per Month',
                                      style: TextStyle(
                                          fontSize: 15, fontWeight: FontWeight.bold),
                                    )
                                  ])),

                            ),
                            ListTile(
                              title: Padding(
                                padding: const EdgeInsets.only(top: 15.0),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(top: 8.0 , right: 10),
                                          child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                BorderRadius.circular(50.0),
                                                color: WedlockPalette.blue75,
                                              ),
                                              child: const Icon(
                                                Icons.check,
                                                size: 20.0,
                                                color: AppColor.secondaryColor,
                                              )),
                                        ),
                                        const Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    top: 8.0, left: 4),
                                                child: Text(
                                                  "Send unlimited messages",
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                    AppColor.whiteColor,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(top: 8.0 , right: 10),
                                          child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                BorderRadius.circular(50.0),
                                                color: WedlockPalette.blue75,
                                              ),
                                              child: const Icon(
                                                Icons.check,
                                                size: 20.0,
                                                color: AppColor.secondaryColor,
                                              )),
                                        ),
                                        const Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    top: 8.0, left: 4),
                                                child: Text(
                                                  "View upto 75 Contact Numbers",
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                    AppColor.whiteColor,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(top: 8.0 ,right: 10),
                                          child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                BorderRadius.circular(50.0),
                                                color: WedlockPalette.blue75,
                                              ),
                                              child: const Icon(
                                                Icons.check,
                                                size: 20.0,
                                                color: AppColor.secondaryColor,
                                              )),
                                        ),
                                        const Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    top: 8.0, left: 4),
                                                child: Text(
                                                  "3 Shaadi Live passes worth ₹1500",
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                    AppColor.whiteColor,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(top: 8.0 ,right: 10),
                                          child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                BorderRadius.circular(50.0),
                                                color: WedlockPalette.blue75,
                                              ),
                                              child: const Icon(
                                                Icons.check,
                                                size: 20.0,
                                                color: Colors.grey,
                                              )),
                                        ),
                                        const Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    top: 8.0, left: 4),
                                                child: Text(
                                                  "Stand out from other profiles",
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                          const EdgeInsets.only(top: 8.0 , right: 10),
                                          child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                BorderRadius.circular(50.0),
                                                color: WedlockPalette.blue75,
                                              ),
                                              child: const Icon(
                                                Icons.check,
                                                size: 20.0,
                                                color: Colors.grey,
                                              )),
                                        ),
                                        const Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    top: 8.0, left: 4),
                                                child: Text(
                                                  "Let Matches contact you directly",
                                                  style: TextStyle(
                                                    fontSize: 12.0,
                                                    fontWeight: FontWeight.bold,
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                    for (final line in const [
                                      "Email confirmed at sign-up",
                                      "Mobile number confirmed by one-time code",
                                      "Password plus one-time code at log-in",
                                    ])
                                      Row(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                                top: 8.0, right: 10),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                shape: BoxShape.rectangle,
                                                borderRadius:
                                                    BorderRadius.circular(50.0),
                                                color: WedlockPalette.blue75,
                                              ),
                                              child: const Icon(
                                                Icons.check,
                                                size: 20.0,
                                                color: AppColor.secondaryColor,
                                              ),
                                            ),
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 8.0, left: 4),
                                              child: Text(
                                                line,
                                                style: const TextStyle(
                                                  fontSize: 12.0,
                                                  fontWeight: FontWeight.bold,
                                                  color: AppColor.whiteColor,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                              ),
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CustomIconButton(
                    label: "Get Started",
                    onPressed: () {},
                    textColor: AppColor.secondaryColor,
                    backgroundColor: AppColor.whiteColor,
                    borderColor: AppColor.primaryColor,
                    width:AppSizes.blockSizeHorizontal*110,
                  ),
                )
              ],
            ),
          ),
        );
      });
}
