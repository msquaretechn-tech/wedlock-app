import 'package:flutter/material.dart';
import '../../../../resources/strings/app_strings.dart';
import '../../../../resources/colors/app_color.dart';
import '../../../../resources/style/style.dart';

class FileSelectModal extends StatelessWidget {
  const FileSelectModal({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        children: [
          const SizedBox(
            height: 20,
          ),
          AlertDialog(
            insetPadding: const EdgeInsets.all(1),
            backgroundColor: AppColor.whiteColor,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            content: Stack(
              children: <Widget>[
                Positioned(
                  bottom: 60,
                  left: 0,
                  right: 0,
                  child: Dialog(
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(Radius.circular(20)),
                    ),
                    child: Container(
                      height: 220,
                      padding: const EdgeInsets.all(8.0),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.all(Radius.circular(20)),
                      ),
                      child: Container(
                        height: 220,
                        padding: const EdgeInsets.all(8.0),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Flexible(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: AppColor.secondaryColor),
                                          child: IconButton(
                                            icon: const Icon(
                                              Icons.camera_alt,
                                              color: Colors.white,
                                              size: 30,
                                            ),
                                            onPressed: () {},
                                          ),
                                        ),
                                        Text(
                                          AppStrings.camera,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        )
                                      ],
                                    ),
                                    Column(
                                      //crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: AppColor.secondaryColor),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1.0),
                                          child: IconButton(
                                              icon: const Icon(
                                                Icons.mic,
                                                color: Colors.white,
                                                size: 30,
                                              ),
                                              onPressed: () {}),
                                        ),
                                        Text(
                                          AppStrings.record,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        )
                                      ],
                                    ),
                                    Column(
                                      //crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: AppColor.secondaryColor),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1.0),
                                          child: IconButton(
                                              icon: const Icon(
                                                Icons.person,
                                                color: Colors.white,
                                                size: 30,
                                              ),
                                              onPressed: () {}),
                                        ),
                                        Text(
                                          AppStrings.contact,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Flexible(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: AppColor.secondaryColor),
                                          // margin: const EdgeInsets.symmetric(horizontal: 1.0),
                                          child: IconButton(
                                            icon: const Icon(
                                              Icons.image_outlined,
                                              color: Colors.white,
                                              size: 30,
                                            ),
                                            onPressed: () {},
                                          ),
                                        ),
                                        Text(
                                          AppStrings.gallery,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        )
                                      ],
                                    ),
                                    Column(
                                      //crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: AppColor.secondaryColor),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1.0),
                                          child: IconButton(
                                              icon: const Icon(
                                                Icons.location_on,
                                                color: Colors.white,
                                                size: 30,
                                              ),
                                              onPressed: () {}),
                                        ),
                                        Text(
                                          AppStrings.myLocation,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        )
                                      ],
                                    ),
                                    Column(
                                      //crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 60,
                                          width: 60,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(50),
                                              color: AppColor.secondaryColor),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 1.0),
                                          child: IconButton(
                                              icon: const Icon(
                                                Icons.file_copy,
                                                color: Colors.white,
                                                size: 30,
                                              ),
                                              onPressed: () {}),
                                        ),
                                        Text(
                                          AppStrings.documents,
                                          style: getMediumStyle(
                                              color: Colors.black),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

void fileSelectModal(BuildContext context) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return const FileSelectModal();
    },
  );
}
