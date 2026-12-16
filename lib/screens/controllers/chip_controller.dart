import 'package:get/get.dart';

class ChipController extends GetxController {
  // 2 = Discover, the first chip on Home ("All" = 0 is no longer shown).
  var activeChipIndex = (2).obs;

  void setActiveChip(int index) {
    activeChipIndex.value = index;
  }
}
