

import 'package:atd/models/return_quantity_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

class NonDisealDeliveryController extends GetxController{

  @override
  void onInit() {
    super.onInit();
    // Initialize the list with TextEditingController instances
    textEditingControllerList = List.generate(
      5,
          (_) => TextEditingController(),
    );
  }



  Rx<bool> isAcceptTermsAndConditions = false.obs;

  RxList<String?> quantities = <String?>[].obs;

  RxList<String?> cylinderCategory = <String?>[].obs;
  RxList<ReturnQuantityModel> returnQuantityModel = <ReturnQuantityModel>[].obs;






  RxInt selectedProductIndexValue = (-1).obs;

  RxString returnTotalQuantityValue = '0'.obs;

  RxList<int> selectedIndices = <int>[].obs;

  List<TextEditingController> textEditingControllerList = [];

  bool isCheckboxSelected(int index) {
    return selectedIndices.contains(index);
  }

  void toggleCheckbox(int index, bool isSelected) {
    if (isSelected) {
      selectedIndices.add(index);
    } else {
      selectedIndices.remove(index);
    }
  }

  Rx<bool> productsListvalue = false.obs;
   // Rx<bool> selectedProductIndexValue = false.obs;



}