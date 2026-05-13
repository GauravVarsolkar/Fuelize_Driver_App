import 'package:atd/features/routine_feature/data/models/additonal_charge.dart';
import 'package:atd/features/routine_feature/display/pages/delivery/delivery_invoice_screen.dart';
import 'package:atd/utils/widgets/custom_alert_dialog.dart';
import 'package:atd/utils/widgets/provider_export.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../utils/widgets/failure_dialog.dart';
import '../../../../../utils/widgets/failure_dialog_with_retry.dart';
import '../../../../login_feature/data/models/session_stage.dart';
import '../../../../non_diseal_delivery/lpg_return_and_deliver_screen.dart';
import '../../../../non_diseal_delivery/lpg_return_and_delivery_screen_controller.dart';
import '../../../../non_diseal_delivery/scanner_screen.dart';
import '../../../data/models/asset.dart';
import 'create_asset_report_screen.dart';
import 'package:atd/features/routine_feature/display/widgets/title_content.dart';
import 'package:flutter/material.dart';
import '../../../../../utils/utils_export.dart';
import 'dispensing_screen.dart';
import '../../../../../i18n/translated_widgets.dart';
final ValueNotifier<int> indexValue = ValueNotifier(0);

class DeliveryScreen extends StatefulWidget {
  final int? index;
  final String? cameFrom;
  final double? dispensedQty;
  final double? startTotalizer;
  final double? endTotalizer;

  const DeliveryScreen(
      {Key? key,
      this.index,
      this.cameFrom,
      this.dispensedQty,
      this.startTotalizer,
      this.endTotalizer})
      : super(key: key);

  @override
  State<DeliveryScreen> createState() => _DeliveryScreenState();
}

class _DeliveryScreenState extends State<DeliveryScreen> {
  final totalizerDuLeftController = TextEditingController();
  final totalizerDuRightController = TextEditingController();
  final nonDisealDeliveryController = Get.put(NonDisealDeliveryController());
  Asset? dropDownAsset;
  XFile? image;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.dispensedQty == 0.0) {
      Future.delayed(Duration.zero, () {
        showDialog(
            context: context,
            builder: (context) => FailureDialogWithRetry(
                  content: "Failed to deliver order",
                  onCancel: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  onRetry: () {
                    Navigator.pop(context);
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: ((context) => DeliveryScreen(
                              index: indexValue.value,
                              cameFrom: "DashboardScreen",
                            ))));
                  },
                ));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    setState(() {});
    print('${widget.index}');
    print('Came from ${widget.cameFrom}');
    print('Qty:${widget.dispensedQty}');
    print('Totalizer Value${widget.endTotalizer}');
    print('Start Totalizer${widget.startTotalizer}');

    final routineProvider = Provider.of<RoutinesProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);
    final productName =
    (routineProvider.productDetails?.name ?? '').trim().toLowerCase();
    debugPrint('Dispensing for: $productName');
    final bool isDiesel   = productName.contains('diesel');
    return WillPopScope(
      onWillPop: () async => true,
      child: Scaffold(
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
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Card(
                          color: white500,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 20, top: 10, bottom: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 10),
                                Center(
                                  child: TranslatedText(
                                    "Order Details",
                                    style:
                                        Theme.of(context).textTheme.titleMedium,
                                  ),
                                ),
                                const SizedBox(height: 20),
                                TitleContent(
                                  title: "Name",
                                  content: routineProvider
                                      .routines[widget.index ?? 0].name
                                      .toString(),
                                ),
                                routineProvider.productDetails?.id == 3 ||
                                        routineProvider.productDetails?.id == 2
                                    ? TitleContent(
                                        title: "Product Name",
                                        content: routineProvider
                                                .productDetails?.name ??
                                            "")
                                    : const IgnorePointer(),
                                TitleContent(
                                  title: "POC",
                                  content: routineProvider
                                      .routines[widget.index ?? 0].pocName
                                      .toString(),
                                ),
                                TitleContent(
                                  title: "Contact No",
                                  content: routineProvider
                                      .routines[widget.index ?? 0].pocMobile
                                      .toString(),
                                ),
                                TitleContent(
                                  title: "Total Price",
                                  content:
                                      "${routineProvider.dashBoard?.currency ?? ""} ${routineProvider.routines[widget.index ?? 0].price}",
                                ),
                                TitleContent(
                                  title: "Quantity",
                                  content:
                                      "${routineProvider.routines[widget.index ?? 0].quantity} ",
                                  isBold: true,
                                ),
                                routineProvider.planDetails?.catId == 1
                                    ? routineProvider
                                                .routines[widget.index ?? 0]
                                                .pricePerLitre ==
                                            null
                                        ? IgnorePointer()
                                        : TitleContent(
                                            title: "Price Per Litre",
                                            content:
                                                "zm ${routineProvider.routines[widget.index ?? 0].pricePerLitre ?? ""}",
                                            isBold: true,
                                          )
                                    : IgnorePointer(),
                                widget.cameFrom == "MDUAPP"
                                    ? TitleContent(
                                        title: "Dispensed Quantity",
                                        content: "${widget.dispensedQty}L",
                                        // Start TOT Value${widget.startTotalizer},End TOT Value${widget.endTotalizer}",
                                        isBold: true,
                                      )
                                    : IgnorePointer(),
                                      widget.cameFrom == "MDUAPP"
                                    ? TitleContent(
  title: "Totalizer",
  content: "${widget.startTotalizer}L, ${widget.endTotalizer}L",
  isBold: true,
)

                                    : IgnorePointer(),
                                     
                              ],
                            ),
                          ),
                        ),
                        Card(
                          color: white500,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: Padding(
                            padding: const EdgeInsets.only(
                                left: 20, right: 20, top: 10, bottom: 20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 10),
                                routineProvider.productDetails?.id == 1
                                    ? Center(
                                        child: TranslatedText(
                                          "Asset Report Summary",
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleMedium,
                                        ),
                                      )
                                    : IgnorePointer(),
                                routineProvider.productDetails?.id == 1
                                    ? SizedBox(height: 20)
                                    : IgnorePointer(),
                                routineProvider.productDetails?.id == 1
                                    ? Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 2),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            const TranslatedText("Total"),
                                            routineProvider
                                                        .routines[
                                                            widget.index ?? 0]
                                                        .endQuantity !=
                                                    routineProvider
                                                        .routines[
                                                            widget.index ?? 0]
                                                        .quantity
                                                ? TranslatedText(
                                                    "${widget.dispensedQty ?? 0.0}L / ${routineProvider.routines[widget.index ?? 0].quantity} L",
                                                    style: const TextStyle(
                                                        color: red500,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  )
                                                : TranslatedText(
                                                    "${routineProvider.routines[widget.index ?? 0].endQuantity} / ${routineProvider.routines[widget.index ?? 0].quantity} L",
                                                    style: const TextStyle(
                                                        color: green500,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                          ],
                                        ),
                                      )
                                    : IgnorePointer(),
                                routineProvider.productDetails?.id == 1
                                    ? const Divider()
                                    : const IgnorePointer(),
                                routineProvider.productDetails?.id == 1
                                    ? ListView.builder(
                                        itemCount: routineProvider
                                            .routines[widget.index ?? 0]
                                            .assetsReport
                                            .length,
                                        shrinkWrap: true,
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemBuilder: ((context, index) {
                                          return Column(
                                            children: [
                                              InkWell(
                                                onLongPress: () =>
                                                    routineProvider
                                                        .removeAssetReport(
                                                            routineIndex:
                                                                widget.index ??
                                                                    0,
                                                            index: index),
                                                child: Ink(
                                                  child: Column(
                                                    children: [
                                                      TitleContent(
                                                        title: 'Asset',
                                                        content: routineProvider
                                                            .routines[
                                                                widget.index ??
                                                                    0]
                                                            .assetsReport[index]
                                                            .name,
                                                      ),
                                                      TitleContent(
                                                        title: 'Type',
                                                        content: routineProvider
                                                            .routines[
                                                                widget.index ??
                                                                    0]
                                                            .assetsReport[index]
                                                            .type
                                                            .toString(),
                                                      ),
                                                      TitleContent(
                                                        title: 'Quantity',
                                                        content:
                                                            '${routineProvider.routines[this.widget.index ?? 0].assetsReport[index].endQuantity} L',
                                                        isBold: true,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                              const Divider(),
                                            ],
                                          );
                                        }))
                                    : IgnorePointer(),
                                Row(
                                  children: [
                                    // CustomButton(onTap: (){
                                    //
                                    //   Navigator.push(
                                    //     context,
                                    //     MaterialPageRoute(builder: (context) => LpgReturnAndDeliverScreen()),
                                    //     // MaterialPageRoute(builder: (context) => ScannerScreen()),
                                    //   );
                                    // }, title: "Qr"),
                                    /*(widget.cameFrom == "DashboardScreen" &&
                                            routineProvider
                                                    .productDetails?.id !=
                                                2 &&
                                            routineProvider
                                                    .productDetails?.id !=
                                                3)*/(widget.cameFrom == "DashboardScreen" && isDiesel)
                                        ? Expanded(
                                            child: CustomButton(
                                              onTap: () {
                                                indexValue.value =
                                                    widget.index ?? 0;
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder:
                                                          (context) =>
                                                              DispensingScreen(
                                                                quantity: routineProvider
                                                                    .routines[
                                                                        widget.index ??
                                                                            0]
                                                                    .quantity
                                                                    ?.toInt(),
                                                                orderId: routineProvider
                                                                    .routines[
                                                                        widget.index ??
                                                                            0]
                                                                    .orderId,
                                                                otp: routineProvider
                                                                    .routines[
                                                                        widget.index ??
                                                                            0]
                                                                    .otp,
                                                              )),
                                                ).then((value) {
                                                  Navigator.pop(context);
                                                });

                                                // DispensingScreen();
                                                // openAnotherApp();
                                              },
                                              title:
                                                  "Click to start dispenseing",
                                              backgroundColor: Colors.red,
                                              textColor: Colors.white,
                                            ),
                                          )
                                        : ((routineProvider.productDetails
                                                            ?.id ==
                                                        2 ||
                                                    routineProvider
                                                            .productDetails
                                                            ?.id ==
                                                        3) &&
                                                widget.cameFrom ==
                                                    "DashboardScreen")
                                            ? Expanded(
                                                child: CustomButton(
                                                    onTap: () {
                                                      Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                LpgReturnAndDeliverScreen(
                                                                  index: widget
                                                                          .index ??
                                                                      0,
                                                                  id: routineProvider
                                                                          .productDetails
                                                                          ?.id ??
                                                                      0,
                                                                  productName:
                                                                      routineProvider
                                                                              .productDetails
                                                                              ?.name ??
                                                                          "",
                                                                  quantity: routineProvider
                                                                          .routines[widget.index ??
                                                                              0]
                                                                          .quantity
                                                                          ?.toInt() ??
                                                                      0,
                                                                )),
                                                      );
                                                    },
                                                    backgroundColor: Colors.red,
                                                    textColor: Colors.white,
                                                    title: routineProvider
                                                                .productDetails
                                                                ?.id ==
                                                            3
                                                        ? "Deliver Cylinder"
                                                        : 'Deliver ${routineProvider.productDetails?.name ?? ""}'),
                                              )
                                            : Expanded(
                                                child: CustomButton(
                                                    backgroundColor: Colors.red,
                                                    textColor: Colors.white,
                                                    onTap:
                                                        routineProvider
                                                                    .productDetails
                                                                    ?.id ==
                                                                1
                                                            ? () => finishClickEvent(
                                                                context,
                                                                widget.index ??
                                                                    0,
                                                                routineProvider,
                                                                loginProvider)
                                                            : () async {
                                                                // saveClickEvent(
                                                                //   context: context,
                                                                //    asset: dropDownAsset!,
                                                                //    image: image,
                                                                //   quantity: widget.dispensedQty?.toDouble() ?? 0,
                                                                //   // imageUploadProvider: imageUploadProvider,
                                                                //   routineProvider: routineProvider,
                                                                //   loginProvider: loginProvider,
                                                                //   index: widget.index??0,
                                                                // );

                                                                routineProvider
                                                                    .routines[
                                                                        widget.index ??
                                                                            0]
                                                                    .endQuantity = widget
                                                                        .dispensedQty
                                                                        ?.toDouble() ??
                                                                    0;

                                                                catId.value =
                                                                    routineProvider
                                                                            .productDetails
                                                                            ?.id ??
                                                                        0;
                                                                if (routineProvider
                                                                        .routines[
                                                                            widget.index ??
                                                                                0]
                                                                        .quantity !=
                                                                    routineProvider
                                                                        .routines[
                                                                            widget.index ??
                                                                                0]
                                                                        .endQuantity) {
                                                                  await calculateBill(
                                                                          routineProvider,
                                                                          context,
                                                                          loginProvider,
                                                                          widget.index ??
                                                                              0)
                                                                      .then(
                                                                          (isSuccess) {
                                                                    for (AdditionCharge additionCharge in routineProvider
                                                                            .routines[widget.index ??
                                                                                0]
                                                                            .additionalChargesList ??
                                                                        []) {
                                                                      if (additionCharge
                                                                              .breakUpType ==
                                                                          'total_payable_bill') {
                                                                        routineProvider
                                                                            .routines[widget.index ??
                                                                                0]
                                                                            .endPrice = additionCharge.value;
                                                                        break;
                                                                      }
                                                                    }
                                                                    Navigator.of(
                                                                            context)
                                                                        .push(
                                                                      MaterialPageRoute(
                                                                          builder: ((context) =>
                                                                              DeliveryInvoiceScreen(index: widget.index ?? 0))),
                                                                    );
                                                                  });
                                                                } else {
                                                                  routineProvider
                                                                          .routines[widget.index ??
                                                                              0]
                                                                          .endPrice =
                                                                      routineProvider
                                                                          .routines[widget.index ??
                                                                              0]
                                                                          .price;
                                                                  catId.value =
                                                                      routineProvider
                                                                              .productDetails
                                                                              ?.id ??
                                                                          0;

                                                                  // routineQuantity.value =

                                                                  Navigator.of(
                                                                          context)
                                                                      .push(MaterialPageRoute(
                                                                          builder: ((context) =>
                                                                              DeliveryInvoiceScreen(index: widget.index ?? 0))));
                                                                }
                                                              },
                                                    title: 'Finish')),
                                    routineProvider.productDetails?.id == 1
                                        ? const SizedBox(width: 10)
                                        : const IgnorePointer(),
                                    // routineProvider.productDetails?.id == 1
                                    //     ? FloatingActionButton(
                                    //         onPressed: () =>
                                    //             Navigator.of(context).push(
                                    //           MaterialPageRoute(
                                    //               builder: ((context) =>
                                    //                   CreateAssetReportScreen(
                                    //                     routine: routineProvider
                                    //                             .routines[
                                    //                         widget.index ?? 0],
                                    //                     index: widget.index ?? 0,
                                    //                   ))),
                                    //         ),
                                    //         child: const Icon(Icons.add),
                                    //       )
                                    //     : IgnorePointer(),
                                  ],
                                )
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
    );
  }

  Future<void> finishClickEvent(BuildContext context, int index,
      RoutinesProvider routineProvider, LoginProvider loginProvider) async {
    if (widget.endTotalizer != 0) {
      final totalizerDuLeftReading = widget.endTotalizer ?? 0.0;

      routineProvider.routines[index].endQuantity =
          widget.dispensedQty?.toDouble() ?? 0;

      if (totalizerDuLeftReading != null
          // &&
          // totalizerDuRightReading != null
          ) {
        routineProvider.routines[index].endTotalizerDuLeft =
            totalizerDuLeftReading;
 routineProvider.routines[index].endTotalizerDuRight =
            widget.endTotalizer ?? 0.0;
        routineProvider.routines[index].endTotalizerDuRight =
            widget.startTotalizer ?? 0.0;
        routineProvider.notifyDataChange();
        if (routineProvider.routines[index].quantity !=
            routineProvider.routines[index].endQuantity) {
          await calculateBill(routineProvider, context, loginProvider, index)
              .then((isSuccess) {
            for (AdditionCharge additionCharge
                in routineProvider.routines[index].additionalChargesList ??
                    []) {
              if (additionCharge.breakUpType == 'total_payable_bill') {
                routineProvider.routines[index].endPrice = additionCharge.value;
                break;
              }
            }
            Navigator.of(context).push(MaterialPageRoute(
                builder: ((context) => DeliveryInvoiceScreen(index: index))));
          });
        } else {
          routineProvider.routines[index].endPrice =
              routineProvider.routines[index].price;

          Navigator.of(context).push(MaterialPageRoute(
              builder: ((context) => DeliveryInvoiceScreen(index: index))));
        }
      }
    } else {
      showDialog(
        context: context,
        builder: (context) => CustomAlertDialog(
          isTotalizer: true,
          totalizerDuLeftController: totalizerDuLeftController,
          totalizerDuRightController: totalizerDuRightController,
          onTapSave: () async {
            routineProvider.routines[index].endQuantity =
                widget.dispensedQty?.toDouble() ?? 0;

            final totalizerDuLeftReading =
                double.tryParse(totalizerDuLeftController.text.toString());
            final totalizerDuRightReading =
                double.tryParse(totalizerDuRightController.text.toString());
            if (totalizerDuLeftReading != null
                // &&
                // totalizerDuRightReading != null
                ) {
              routineProvider.routines[index].endTotalizerDuLeft =
                  totalizerDuLeftReading;
              routineProvider.routines[index].endTotalizerDuRight =
                  totalizerDuRightReading;
              routineProvider.notifyDataChange();
              if (routineProvider.routines[index].quantity !=
                  routineProvider.routines[index].endQuantity) {
                await calculateBill(
                        routineProvider, context, loginProvider, index)
                    .then((isSuccess) {
                  for (AdditionCharge additionCharge in routineProvider
                          .routines[index].additionalChargesList ??
                      []) {
                    if (additionCharge.breakUpType == 'total_payable_bill') {
                      routineProvider.routines[index].endPrice =
                          additionCharge.value;
                      break;
                    }
                  }
                  Navigator.of(context).push(MaterialPageRoute(
                      builder: ((context) =>
                          DeliveryInvoiceScreen(index: index))));
                });
              } else {
                routineProvider.routines[index].endPrice =
                    routineProvider.routines[index].price;

                Navigator.of(context).push(MaterialPageRoute(
                    builder: ((context) =>
                        DeliveryInvoiceScreen(index: index))));
              }
            }
          },
          onTapCancel: () => Navigator.of(context).pop(),
        ),
      );
    }
  }

  Future<bool> calculateBill(RoutinesProvider routineProvider,
      BuildContext context, LoginProvider loginProvider, int index) async {
    return await routineProvider.eitherFailureOrGetBill(
        apiToken: loginProvider.userDetails!.apiToken!, index: index);
  }
}
