import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui';
import 'package:atd/core/services/image_picker_service.dart';
import 'package:atd/features/image_upload_feature/display/providers/image_upload_provider.dart';
import 'package:atd/features/vehicle_readings_feature/data/models/image_details.dart';
import 'package:atd/utils/utils_export.dart';
import 'package:atd/utils/widgets/camera_button.dart';
import 'package:atd/utils/widgets/failure_dialog.dart';
import 'package:atd/utils/widgets/routine_info_alert_dialog.dart';
import 'package:atd/utils/widgets/signature_button.dart';
import 'package:atd/utils/widgets/signature_pad_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_signature_pad/flutter_signature_pad.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:provider/provider.dart';
import '../../../../login_feature/data/models/session_stage.dart';
import '../../../../login_feature/display/provider/login_provider.dart';
import '../../providers/routines_provider.dart';
import '../../widgets/title_content.dart';
import 'delivery_invoice_controller.dart';
import '../../../../../i18n/translated_widgets.dart';
final ValueNotifier<bool> paymentCollectValue = ValueNotifier(false);

class DeliveryInvoiceScreen extends StatefulWidget {
  final int index;

  const DeliveryInvoiceScreen({Key? key, required this.index})
      : super(key: key);

  @override
  State<DeliveryInvoiceScreen> createState() => _DeliveryInvoiceScreenState();
}

class _DeliveryInvoiceScreenState extends State<DeliveryInvoiceScreen> {
  ByteData _img = ByteData(0);

  final TextEditingController receiverNameController = TextEditingController();

  final deliveryInvoiceController = Get.put(DeliveryInvoiceController());
TextEditingController poNumberController = TextEditingController();
TextEditingController dnNumberController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final routineProvider = Provider.of<RoutinesProvider>(context);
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
              child: Center(
                child: SingleChildScrollView(
                  child: Card(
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TranslatedText(
                                "Delivery Invoice",
                                style: Theme.of(context).textTheme.titleMedium,
                              ),
                              const SizedBox(width: 10),
                              GestureDetector(
                                onTap: () {
                                  routineProvider.notifyDataChange();
                                  showDialog(
                                      context: context,
                                      builder: (context) {
                                        return RoutineInfoAlertDialog(
                                            routine: routineProvider
                                                .routines[widget.index],
                                            onTapCancel: () =>
                                                Navigator.of(context).pop());
                                      });
                                },
                                child: const Icon(
                                  Icons.info,
                                  color: primary500,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          TitleContent(
                            title: "Name",
                            content:
                                routineProvider.routines[widget.index].name,
                          ),
                          TitleContent(
                            title: "Vehicle",
                            content:
                                loginProvider.userDetails?.vehicleRegNo ?? '',
                          ),
                          TitleContent(
                            title: "Address",
                            content:
                                routineProvider.routines[widget.index].address,
                          ),
                          TitleContent(
                            title: "Payment Mode",
                            content: routineProvider
                                .routines[widget.index].paymentMode
                                .toString(),
                          ),
                          TitleContent(
                            title: "Quantity",
                            content:
                                "${routineProvider.routines[widget.index].quantity} ",
                          ),
                          routineProvider.productDetails?.id == 1
                              ? TitleContent(
                                  title: "Delivered Quantity",
                                  content:
                                      "${routineProvider.routines[widget.index].endQuantity}",
                                  isBold: true,
                                )
                              : IgnorePointer(),
                          routineProvider.routines[widget.index].id == 1
                              ? TitleContent(
                                  title: "Total Assets Delivered",
                                  content: routineProvider
                                      .routines[widget.index]
                                      .assetsReport
                                      .length
                                      .toString(),
                                  isBold: true,
                                )
                              : const IgnorePointer(),
                          routineProvider.routines[widget.index]
                                      .additionalChargesList !=
                                  null
                              ? ListView.builder(
                                  itemCount: routineProvider
                                      .routines[widget.index]
                                      .additionalChargesList!
                                      .length,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return Column(
                                      children: [
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        TitleContent(
                                            title: routineProvider
                                                .routines[this.widget.index]
                                                .additionalChargesList![index]
                                                .label,
                                            content:
                                                '${routineProvider.routines[this.widget.index].additionalChargesList![index].value.toString()} ${routineProvider.dashBoard?.currency ?? ""}'),
                                      ],
                                    );
                                  },
                                )
                              : const SizedBox.shrink(),
                       
                          routineProvider.routines[widget.index].recieverName !=
                                      null &&
                                  routineProvider
                                          .routines[widget.index].imageList !=
                                      null
                              ? Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    TitleContent(
                                        isBold: true,
                                        title: 'Receiver Name',
                                        content: routineProvider
                                            .routines[widget.index].recieverName
                                            .toString()),
                                    const TitleContent(
                                        isBold: true,
                                        title: 'Receiver Signature',
                                        content: 'Attached'),
                                  ],
                                )
                              : const TitleContent(
                                  title: 'Receiver Details', content: 'NA'),

                      TextField(
  controller: poNumberController,
  decoration: InputDecoration(
    labelText: 'Enter PO Number',
    border: OutlineInputBorder(),
  ),
),

SizedBox(height: 16),

TextField(
  controller: dnNumberController,
  decoration: InputDecoration(
    labelText: 'Enter DN Number',
    border: OutlineInputBorder(),
  ),
),

                       
                          const SizedBox(
                            height: 5,
                          ),

                          routineProvider.routines[widget.index].paymentMode ==
                                  "cod"
                              ? Obx(() {
                                  return Row(
                                    children: [
                                      SizedBox(
                                        height: 20,
                                        width: 20,
                                        child: Checkbox(
                                          tristate: true,
                                          value: deliveryInvoiceController
                                              .isAcceptTermsAndConditions.value,
                                          onChanged: (bool? value) {
                                            paymentCollectValue.value =
                                                value ?? false;

                                            deliveryInvoiceController
                                                .isAcceptTermsAndConditions
                                                .value = value ?? false;
                                          },
                                        ),
                                      ),
                                      SizedBox(
                                        width: 10,
                                      ),
                                      TranslatedText("Payment Collected"),
                                    ],
                                  );
                                })
                              : IgnorePointer(),
                          const SizedBox(
                            height: 10,
                          ),

                     
                          Row(
                            children: [
                              Expanded(
                                  child: CustomButton(
                                      backgroundColor: Colors.red,
                                      textColor: Colors.white,
                                      onTap: () {
                                        if (routineProvider
                                                .routines[widget.index]
                                                .paymentMode ==
                                            "cod") {
                                          paymentCollectValue.value == true
                                              ? finishClickEvent(
                                                  context,
                                                  loginProvider,
                                                  routineProvider,
                                                  widget.index)
                                              : showSnackBar(
                                                  context: context,
                                                  message:
                                                      'Please Collect the Payment',
                                                );
                                          deliveryInvoiceController
                                              .isAcceptTermsAndConditions
                                              .value = false;
                                        }

                                        if (routineProvider
                                                .routines[widget.index]
                                                .paymentMode !=
                                            "cod") {
                                          finishClickEvent(
                                              context,
                                              loginProvider,
                                              routineProvider,
                                              widget.index);
                                        }
                                      },
                                      title: 'Finish')),
                              const SizedBox(width: 10),
                              SignatureButton(
                                onTap: () => signatureClickEvent(
                                    context,
                                    routineProvider,
                                    widget.index,
                                    loginProvider,
                                    imageUploadProvider),
                              ),
                              // const SizedBox(width: 10),
                              // CameraButton(
                              //   onTap: () => receiptClickEvent(
                              //       context,
                              //       loginProvider,
                              //       routineProvider,
                              //       widget.index,
                              //       imageUploadProvider),
                              // ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void signatureClickEvent(
      BuildContext context,
      RoutinesProvider routineProvider,
      int index,
      LoginProvider loginProvider,
      ImageUploadProvider imageUploadProvider) {
    final signState = GlobalKey<SignatureState>();
    showDialog(
      context: context,
      builder: (context) => SignaturePadDialog(
        controller: receiverNameController,
        hintText: 'Receiver name',
        signState: signState,
        onTapSave: () async {
          await signState.currentState?.getData().then((image) async {
            final sign = signState.currentState;
            final image = await sign?.getData();

// Convert the image to a byte array
            final byteData =
                await image?.toByteData(format: ImageByteFormat.png);
            final bytes = byteData?.buffer.asUint8List();

// Save the bytes to a file
            final directory = await getApplicationDocumentsDirectory();
            final path = '${directory.path}/image.png';
            final file = File(path);
            await file.writeAsBytes(bytes!);

            print('File saved at: $path');

            int? imageId = await imageUploadProvider.eitherFailureOrUploadImage(
                imagePath: path,
                apiToken: loginProvider.userDetails!.apiToken!);

            print('image:${imageId}');

            routineProvider.routines[index].managerSignatureId = imageId;

            // receiptClickEvent(context,loginProvider,routineProvider,widget.index,imageUploadProvider,path,fil);

            // final sign = signState.currentState;
            //
            // final image = await sign?.getData();
            //
            // var data = await image?.toByteData(format: ImageByteFormat.png);
            //
            // final encoded = base64.encode(data!.buffer.asUint8List());

            routineProvider.routines[index].recieverName =
                receiverNameController.text.toString();
            // print(imageWidget);

            // routineProvider.routines[index].managerSignatureId = imageId;

            routineProvider.routines[index].receiverSignatureImage = image;

            routineProvider.notifyDataChange();
            Navigator.of(context).pop();
          });
        },
        title: 'Receiver Details',
      ),
    );
  }

  void finishClickEvent(BuildContext context, LoginProvider loginProvider,
    RoutinesProvider routineProvider, int index) async {
  
  // Assign the values from the text controllers
  routineProvider.routines[index].poNumber = poNumberController.text.trim().isEmpty 
      ? '' 
      : poNumberController.text.trim();

  routineProvider.routines[index].dnNumber = dnNumberController.text.trim().isEmpty 
      ? '' 
      : dnNumberController.text.trim();

  // Set the endDateTime
  routineProvider.routines[index].endDateTime = DateTime.now();

  await routineProvider
      .eitherFailureOrPostDeliveryReport(
          apiToken: loginProvider.userDetails!.apiToken!,
          routine: routineProvider.routines[index])
      .then((value) async {
    if (value) {
      await routineProvider
          .eitherFailureOrGetRoutines(
              apiToken: loginProvider.userDetails!.apiToken!)
          .then((isSuccess) {
        if (isSuccess) {
          Navigator.of(context).pushNamed('/dashboard');
        } else {
          showDialog(
            context: context,
            builder: (context) => FailureDialog(
              content: routineProvider.failure != null
                  ? routineProvider.failure!.errorMessage.toString()
                  : '',
            ),
          );
        }
      });
    } else {
      showDialog(
        context: context,
        builder: (context) => FailureDialog(
          content: routineProvider.failure != null
              ? routineProvider.failure!.errorMessage.toString()
              : '',
        ),
      );
    }
  });
}


  void receiptClickEvent(
      BuildContext context,
      LoginProvider loginProvider,
      RoutinesProvider routineProvider,
      int index,
      ImageUploadProvider imageUploadProvider,
      path,
      XFile? image) async {
    // XFile? image = await ImagePickerService.pickImage();
    if (image != null) {
      int? imageId = await imageUploadProvider.eitherFailureOrUploadImage(
          imagePath: path, apiToken: loginProvider.userDetails!.apiToken!);
      if (imageId != null) {
        routineProvider.routines[index].imageList = [
          ImageDetails(image: image, imageId: imageId, imagePath: image.path)
        ];
        showSnackBar(context: context, message: 'Image Attached');
      } else {
        showSnackBar(context: context, message: 'Failed to upload image');
      }
    } else {
      showSnackBar(context: context, message: 'Failed to capture image');
    }
  }
}
