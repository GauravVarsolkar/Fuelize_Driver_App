import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';

import '../../models/return_quantity_model.dart';
import '../../utils/helper.dart';
import '../../utils/palette.dart';
import '../../utils/widgets/custom_background.dart';
import '../../utils/widgets/custom_button.dart';
import '../../utils/widgets/custom_text_field.dart';
import '../../utils/widgets/mobile_simple_scanner.dart';
import '../image_upload_feature/display/providers/image_upload_provider.dart';
import '../login_feature/data/models/session_stage.dart';
import '../login_feature/display/provider/login_provider.dart';
import '../routine_feature/display/pages/delivery/delivery_screen.dart';
import '../routine_feature/display/providers/routines_provider.dart';
import '../vehicle_readings_feature/display/providers/vehicle_details_provider.dart';
import 'lpg_return_and_delivery_screen_controller.dart';
import 'package:atd/i18n/translated_widgets.dart';
final ValueNotifier<int> dispensedQuantityValue = ValueNotifier(0);
final ValueNotifier<int> recivedQuantityValue = ValueNotifier(0);
final ValueNotifier<int> returnQuantityValue = ValueNotifier(0);
final ValueNotifier<bool> securityDepositValue = ValueNotifier(false);
final ValueNotifier<double> routineQuantity = ValueNotifier(0.0);

final ValueNotifier<List<String?>> quantitiesNotifier = ValueNotifier([]);

final ValueNotifier<int> catId = ValueNotifier(0);

bool _isCheckboxVisible = true;

class LpgReturnAndDeliverScreen extends StatefulWidget {
  LpgReturnAndDeliverScreen(
      {super.key,
      required this.index,
      required this.id,
      required this.productName,
      required this.quantity});

  final int index;
  final int id;
  final String productName;
  final int quantity;

  @override
  State<LpgReturnAndDeliverScreen> createState() =>
      _LpgReturnAndDeliverScreenState();
}

class _LpgReturnAndDeliverScreenState extends State<LpgReturnAndDeliverScreen> {
  final dispensedLpController = TextEditingController();

  final recivedLpgController = TextEditingController();

  final otpController = TextEditingController();

  final nonDesealDeliveryController = Get.put(NonDisealDeliveryController());

  String _scanBarCodeResult = '';

  @override
  void dispose() {
    nonDesealDeliveryController.selectedIndices.clear();
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    nonDesealDeliveryController.returnTotalQuantityValue.value = "0";
    print('selectedIndex${nonDesealDeliveryController.selectedIndices}');
    print('selectedIndex2${nonDesealDeliveryController.quantities}');

    final routineProvider = Provider.of<RoutinesProvider>(context);
    final vehicleDetailsProvider =
        Provider.of<VehicleReadingsProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);
    final imageUploadProvider = Provider.of<ImageUploadProvider>(context);

    return Scaffold(
      appBar: AppBar(actions: [
        const Center(child: TranslatedText('Logout')),
        IconButton(
            onPressed: () async {
              await loginProvider
                  .changeSessionStage(sessionStage: SessionStage.logout)
                  .whenComplete(() {
                Navigator.of(context).pushNamed('/login');
              });
            },
            icon: const Icon(Icons.logout)),
        const SizedBox(width: 10),
      ]),
      body: Stack(
        children: [
          const CustomBackground(),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Card(
                      color: white500,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      child: Padding(
                        padding: const EdgeInsets.all(30),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.vertical,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Center(
                                  child: TranslatedText(
                                "Product Delivered Details",
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 17),
                              )),
                              widget.id == 3
                                  ? SizedBox(
                                      height: 15,
                                    )
                                  : IgnorePointer(),

                              SizedBox(
                                height: 10,
                              ),
///Amita
                              Padding(
                                padding: const EdgeInsets.only(left: 8),
                                child: TranslatedText(
                                  "otp: ${routineProvider.routines[widget.index].otp}",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),

                              widget.id == 3
                                  ? const Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: TranslatedText(
                                        "Scan the Barcode of the cylinder",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                    )
                                  : IgnorePointer(),
                              const SizedBox(
                                height: 10,
                              ),
                              widget.id == 3
                                  ? Center(
                                      child: InkWell(
                                          onTap: ScanBarCodeNormal,
                                          child: const Icon(
                                            Icons.document_scanner,
                                            size: 100,
                                          )))
                                  : IgnorePointer(),

                              const SizedBox(
                                height: 15,
                              ),
                              // const Padding(
                              //   padding: EdgeInsets.only(left: 10),
                              //   child: Text(
                              //     "Enter the no of Dispensed Quantity",
                              //     style: TextStyle(fontWeight: FontWeight.bold),
                              //   ),
                              // ),
                              // Padding(
                              //   padding: const EdgeInsets.only(
                              //       left: 10, right: 10, top: 5, bottom: 10),
                              //   child: CustomTextField(
                              //     isNumber: true,
                              //     controller: dispensedLpController,
                              //     hintText: "Enter no dispensed quantity",
                              //   ),
                              // ),
                              // const SizedBox(
                              //   height: 10,
                              // ),

                              ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: routineProvider
                                      .routines[widget.index].products?.length,
                                  itemBuilder: (context, index) {
                                    return Obx(() {
                                      final product = routineProvider
                                          .routines[widget.index]
                                          .products?[index];
                                      return ListTileTheme(
                                        contentPadding:
                                            EdgeInsets.only(top: 10),
                                        child: CheckboxListTile(
                                            contentPadding:
                                                const EdgeInsets.all(0),
                                            title: TranslatedText(
                                              '${routineProvider.routines[widget.index].products?[index].product}  -  ${routineProvider.routines[widget.index].products?[index].quantity}',
                                              style: TextStyle(
                                                  fontWeight: FontWeight.bold),
                                            ),
                                            controlAffinity:
                                                ListTileControlAffinity.leading,
                                            value: nonDesealDeliveryController
                                                .isCheckboxSelected(index),
                                            onChanged: (bool? value) {
                                              nonDesealDeliveryController
                                                  .toggleCheckbox(
                                                      index, value ?? false);
                                              // securityDepositValue.value =
                                              //     value ?? false;
                                              // nonDesealDeliveryController
                                              //     .selectedProductIndexValue
                                              //     .value = index;

                                              // nonDesealDeliveryController
                                              //     .productsListvalue.value =
                                              //     value ?? false;
                                            }),
                                      );
                                    });
                                  }),
                              widget.id == 3
                                  ? const SizedBox(
                                      height: 10,
                                    )
                                  : const IgnorePointer(),
                              (widget.id == 3 &&
                                      routineProvider.routines[widget.index]
                                              .productQuantities !=
                                          0)
                                  ? const Padding(
                                      padding: EdgeInsets.only(left: 10),
                                      child: TranslatedText(
                                        "Enter the no of Return Quantity",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                    )
                                  : IgnorePointer(),

                              (widget.id == 3 &&
                                      routineProvider.routines[widget.index]
                                              .productQuantities !=
                                          0)
                                  ? ListView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemCount: routineProvider
                                          .routines[widget.index]
                                          .cylinderProducts
                                          ?.length,
                                      itemBuilder: (context, index) {
                                        nonDesealDeliveryController
                                                .quantities.value =
                                            List.generate(
                                                routineProvider
                                                        .routines[widget.index]
                                                        .cylinderProducts
                                                        ?.length ??
                                                    0,
                                                (index) => "");
                                        nonDesealDeliveryController
                                                .textEditingControllerList =
                                            List.generate(
                                                routineProvider
                                                        .routines[widget.index]
                                                        .products
                                                        ?.length ??
                                                    0,
                                                (index) =>
                                                    TextEditingController());
                                        return Column(
                                          children: [
                                            SizedBox(
                                              height: 10,
                                            ),
                                            Row(
                                              children: [
                                                Expanded(
                                                        flex: 7,
                                                        child: TranslatedText(
                                                          '${routineProvider.routines[widget.index].cylinderProducts?[index].product}  -  ${routineProvider.routines[widget.index].cylinderProducts?[index].quantity}',
                                                          style: const TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold),
                                                        ),
                                                      ),

                                                Expanded(
                                                        flex: 3,
                                                        child: Container(
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                border: Border.all(
                                                                    color: Colors
                                                                        .grey
                                                                        .withAlpha(
                                                                            50),
                                                                    width: 2)),
                                                            height: 50,
                                                            width: 130,
                                                            child:
                                                                TextFormField(
                                                              controller:
                                                                  nonDesealDeliveryController
                                                                          .textEditingControllerList[
                                                                      index],
                                                              keyboardType:
                                                                  TextInputType
                                                                      .number,
                                                              onChanged:
                                                                  (value) {

                                                                    nonDesealDeliveryController
                                                                        .quantities[
                                                                    index] = value;
                                                                    List<ReturnQuantityModel> returnQuantityList = [];


                                                                for (int i = 0;
                                                                    i <
                                                                        nonDesealDeliveryController
                                                                            .quantities
                                                                            .length;
                                                                    i++) {
                                                                  returnQuantityList.add(
                                                                    ReturnQuantityModel(
                                                                      quantity:
                                                                          nonDesealDeliveryController
                                                                              .quantities[i],
                                                                      productName:
                                                                          routineProvider.routines[widget.index].products?[i].product ??
                                                                              "",
                                                                    ),
                                                                  );
                                                                }

                                                                routineProvider.routines[widget.index].returnQuantityModel = returnQuantityList;


                                                                print(
                                                                    "${nonDesealDeliveryController.textEditingControllerList[index]}");
                                                                print(
                                                                    "${nonDesealDeliveryController.textEditingControllerList}");

                                                                int totalQuantity = nonDesealDeliveryController
                                                                    .quantities
                                                                    .map((quantity) =>
                                                                        int.tryParse(quantity ??
                                                                            '') ??
                                                                        0)
                                                                    .reduce((value,
                                                                            element) =>
                                                                        value +
                                                                        element);

                                                                nonDesealDeliveryController
                                                                        .returnTotalQuantityValue
                                                                        .value =
                                                                    totalQuantity
                                                                        .toString();
                                                              },
                                                              readOnly: false,
                                                              onTap: () {},
                                                              decoration:
                                                                  const InputDecoration(
                                                                hintText:
                                                                    "quantity",
                                                                hintStyle:
                                                                    TextStyle(
                                                                        fontSize:
                                                                            14),
                                                                border:
                                                                    InputBorder
                                                                        .none,
                                                                contentPadding:
                                                                    EdgeInsets
                                                                        .all(
                                                                            10),
                                                                counterText: '',
                                                              ),
                                                            )),
                                                      )

                                              ],
                                            ),
                                            SizedBox(
                                              height: 10,
                                            ),
                                          ],
                                        );
                                      })
                                  : IgnorePointer(),

                              // (widget.id == 3 &&
                              //         routineProvider.routines[widget.index]
                              //                 .productQuantities !=
                              //             0)
                              //     ? Padding(
                              //         padding: const EdgeInsets.only(
                              //             left: 8, right: 8, top: 5, bottom: 8),
                              //         child: CustomTextField(
                              //           isNumber: true,
                              //           controller: recivedLpgController,
                              //           hintText: "Enter no of return Quantity",
                              //           onChanged: (value) {
                              //             returnQuantityValue.value =
                              //                 int.tryParse(value) ?? 0;
                              //             updateCheckboxVisibility(
                              //                 value,
                              //                 routineProvider
                              //                         .routines[widget.index]
                              //                         .productQuantities ??
                              //                     0);
                              //           },
                              //         ),
                              //       )
                              //     : const IgnorePointer(),
                              // const SizedBox(
                              //   height: 10,
                              // ),
                              // widget.id == 3
                              //     ? SizedBox(height: 20,)
                              //     : IgnorePointer(),
                              // Text("BarCode Matched: $_scanBarCodeResult")
                              //     ,
                              (widget.id == 3) ? Obx(() {
                                return TranslatedText(
                                  'Total Return Quantity: ${nonDesealDeliveryController.returnTotalQuantityValue.value}',
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                );
                              }) : const IgnorePointer(),

                              (widget.id == 3)
                                  ? Obx(() {
                                      return Visibility(
                                        visible: (int.tryParse(
                                                    nonDesealDeliveryController
                                                        .returnTotalQuantityValue
                                                        .value) ??
                                                0) <
                                            (routineProvider
                                                    .routines[widget.index]
                                                    .productQuantities ??
                                                0),
                                        child: ListTileTheme(
                                          contentPadding:
                                              const EdgeInsets.only(top: 10),
                                          horizontalTitleGap: 5,
                                          child: CheckboxListTile(
                                              contentPadding:
                                                  const EdgeInsets.all(0),
                                              title: const Align(
                                                alignment: Alignment.topCenter,
                                                child: TranslatedText(
                                                    "Confirm required security deposit amount taken from customer against deficit cylinder returns"),
                                              ),
                                              controlAffinity:
                                                  ListTileControlAffinity
                                                      .leading,
                                              value: nonDesealDeliveryController
                                                  .isAcceptTermsAndConditions
                                                  .value,
                                              onChanged: (bool? value) {
                                                securityDepositValue.value =
                                                    value ?? false;
                                                nonDesealDeliveryController
                                                    .isAcceptTermsAndConditions
                                                    .value = value ?? false;
                                              }),
                                        ),
                                      );
                                    })
                                  : const IgnorePointer(),

                              const SizedBox(
                                height: 10,
                              ),

                              const Padding(
                                padding: EdgeInsets.only(left: 10),
                                child: TranslatedText(
                                  "Enter otp",
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 8, right: 8, top: 5, bottom: 8),
                                child: CustomTextField(
                                  isNumber: true,
                                  controller: otpController,
                                  hintText: "Enter Otp",
                                ),
                              ),
                              // SvgPicture.asset("$imagesPath/barcode_scanner.svg"),
                              widget.id == 3
                                  ? const SizedBox(
                                      height: 10,
                                    )
                                  : IgnorePointer(),
                              CustomButton(
                                onTap: () {
                                  int products = routineProvider
                                          .routines[widget.index]
                                          .products
                                          ?.length ??
                                      0;

                                  for (int i = 0; i < products; i++) {
                                    if (routineProvider.routines[widget.index]
                                            .products?[i].category ==
                                        "Cylinder") {
                                      nonDesealDeliveryController
                                          .cylinderCategory
                                          .add(routineProvider
                                              .routines[widget.index]
                                              .products?[i]
                                              .quantity);

                                      if ((double.tryParse(
                                                  nonDesealDeliveryController
                                                          .quantities[i] ??
                                                      "") ??
                                              0.0) >
                                          (double.tryParse(routineProvider
                                                      .routines[widget.index]
                                                      .products?[i]
                                                      .quantity ??
                                                  "0.0") ??
                                              0)) {
                                        return showSnackBar(
                                            context: context,
                                            message:
                                                "Entered Quantity is more than the actual value");
                                      }
                                    }
                                  }
                                  dispensedQuantityValue.value = routineProvider
                                          .routines[widget.index]
                                          .totalProductQuantities ??
                                      0;
                                  catId.value = widget.id ?? 0;
                                  recivedQuantityValue.value =
                                      int.tryParse(recivedLpgController.text) ??
                                          0;
                                  routineQuantity.value =
                                      widget.quantity.toDouble();

                                  if (widget.id == 2) {
                                    if (otpController.text.isEmpty) {
                                      showSnackBar(
                                        context: context,
                                        message: 'Please Enter Otp',
                                      );
                                    } else if (int.tryParse(
                                            otpController.text) !=
                                        routineProvider
                                            .routines[widget.index].otp) {
                                      showSnackBar(
                                        context: context,
                                        message: 'Invalid Otp',
                                      );
                                    } else if (nonDesealDeliveryController
                                            .selectedIndices.length ==
                                        routineProvider.routines[widget.index]
                                            .products?.length) {
                                      nonDesealDeliveryController
                                          .selectedIndices
                                          .clear();





                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                DeliveryScreen(
                                                  cameFrom:
                                                      "LpgReturnAndDeliverScreen",
                                                  index: widget.index,
                                                )),
                                      )
                                          .then((value) {
                                            nonDesealDeliveryController
                                                .update();
                                          })
                                          .then(
                                              (value) => otpController.clear())
                                          .then((value) => Get.delete<
                                              NonDisealDeliveryController>());
                                      // Perform submit action
                                    } else {
                                      // Show an error message or handle validation failure
                                      showSnackBar(
                                        context: context,
                                        message:
                                            'Please select All the Products to Deliver',
                                      );
                                    }
                                  }

                                  if (widget.id == 3) {
                                    if (otpController.text.isEmpty) {
                                      showSnackBar(
                                        context: context,
                                        message: 'Please Enter Otp',
                                      );
                                    } else if (int.tryParse(
                                            otpController.text) !=
                                        routineProvider
                                            .routines[widget.index].otp) {
                                      showSnackBar(
                                        context: context,
                                        message: 'Invalid Otp',
                                      );
                                    }
                                    else if (nonDesealDeliveryController.quantities.contains("") &&
                                        routineProvider.routines[widget.index]
                                                .productQuantities !=
                                            0) {
                                      showSnackBar(
                                        context: context,
                                        message:
                                            'Please Enter the no of Received Quantity',
                                      );
                                    }
                                    else if ((int.tryParse(
                                                nonDesealDeliveryController
                                                    .returnTotalQuantityValue
                                                    .value) ??
                                            0) >
                                        (routineProvider.routines[widget.index]
                                                .productQuantities ??
                                            0)) {
                                      showSnackBar(
                                        context: context,
                                        message:
                                            'Return Quantity should be less than or Equal to Order Quantity',
                                      );
                                    } else if (nonDesealDeliveryController
                                                .isAcceptTermsAndConditions
                                                .value !=
                                            true &&
                                        ((int.tryParse(nonDesealDeliveryController.returnTotalQuantityValue.value) ?? 0) <
                                            (routineProvider
                                                    .routines[widget.index]
                                                    .productQuantities ??
                                                0))) {
                                      showSnackBar(
                                        context: context,
                                        message:
                                            'Please select the checkbox for security deposit',
                                      );
                                    } else if (nonDesealDeliveryController
                                            .selectedIndices.length ==
                                        routineProvider.routines[widget.index].products?.length) {
                                      nonDesealDeliveryController
                                          .selectedIndices
                                          .clear();
                                      nonDesealDeliveryController.quantities
                                          .clear();

                                      quantitiesNotifier.value =
                                          nonDesealDeliveryController.quantities
                                              .toList();

                                      nonDesealDeliveryController.isAcceptTermsAndConditions.value = false;
                                      print('boolean value : ${
                                          nonDesealDeliveryController
                                              .isAcceptTermsAndConditions.value
                                      }');



                                      print(
                                          'quamtity:${nonDesealDeliveryController.quantities}');

                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                DeliveryScreen(
                                                  cameFrom:
                                                      "LpgReturnAndDeliverScreen",
                                                  index: widget.index,
                                                )),
                                      )
                                          .then(
                                              (value) => otpController.clear())
                                          .then((value) =>
                                              nonDesealDeliveryController
                                                  .selectedIndices
                                                  .clear());
                                      // Perform submit action
                                    } else {
                                      // Show an error message or handle validation failure
                                      showSnackBar(
                                        context: context,
                                        message:
                                            'Please select All the Products to Deliver',
                                      );
                                    }
                                  }
                                },
                                title: 'Submit',
                              )
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  void updateCheckboxVisibility(String value, int length) {
    try {
      int enteredNumber = int.parse(value);
      setState(() {
        _isCheckboxVisible = (enteredNumber < length);
      });
    } catch (e) {
      // Handle invalid input (non-numeric values)
      setState(() {
        _isCheckboxVisible =
            true; // Show the checkbox by default for invalid input
      });
    }
  }

  void ScanBarCodeNormal() async {
    try {
      final res = await Navigator.push<String?>(
        context,
        MaterialPageRoute(
          builder: (context) => const MobileSimpleScannerPage(),
        ),
      );
      setState(() {
        _scanBarCodeResult = (res == null || res == '-1') ? '' : res;
      });
    } on PlatformException {
      setState(() {
        _scanBarCodeResult = "Failed to get Platform version";
      });
    }
  }
}
