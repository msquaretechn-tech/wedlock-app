import 'package:get/get.dart';
import 'dropdown_data_controller.dart';

class DropdownController1 extends GetxController {
  var selectedValue = ''.obs;
  var items = <String>[].obs; // Initialize with appropriate items

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class IncomeController extends GetxController {
  var selectedValue = ''.obs;
  RxList<String> get items => DropdownDataController.instance.incomeList;

  void setSelected(String value) {
    selectedValue.value = value;
  }
}

class GenderDropdownController extends DropdownController1 {
  @override
  void onInit() {
    super.onInit();
    items.assignAll(['Male', 'Female', 'Other']);
  }
}

class AgeDropdownController extends DropdownController1 {
  @override
  void onInit() {
    super.onInit();
    // Example: Age range from 18 to 60
    items.assignAll(List.generate(43, (index) => (index + 18).toString()));
  }
}
