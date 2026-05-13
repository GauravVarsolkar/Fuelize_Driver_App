import 'package:atd/features/dispenser_checks_feature/display/pages/dispenser_checks_screen.dart';
import 'package:atd/features/image_upload_feature/display/providers/image_upload_provider.dart';
import 'package:atd/features/login_feature/data/datasources/login_remote_data_source.dart';
import 'package:atd/features/login_feature/data/models/session_stage.dart';
import 'package:atd/features/login_feature/display/provider/login_provider.dart';
import 'package:atd/features/routine_feature/display/providers/routines_provider.dart';
import 'package:atd/features/routine_feature/display/widgets/title_content.dart';
import 'package:atd/features/vehicle_checks_feature/display/pages/vehicle_checks_screen.dart';
import 'package:atd/features/vehicle_readings_feature/data/models/image_details.dart';
import 'package:atd/features/vehicle_readings_feature/data/models/vehicle_details.dart';
import 'package:atd/features/vehicle_readings_feature/display/providers/vehicle_details_provider.dart';
import 'package:atd/i18n/translated_widgets.dart';
import 'package:atd/utils/widgets/custom_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import '../../../../i18n/t_msg.dart';
import '../../../../utils/utils_export.dart';
import 'package:intl/intl.dart';
import '../../../../utils/widgets/failure_dialog.dart';
import '../../../dispenser_checks_feature/display/providers/dispenser_checks_provider.dart';
import '../../../home_navigation_feature/display/pages/home_screen.dart';
import '../../../routine_feature/display/pages/dashboard_screen.dart';
import '../../../routine_feature/domain/new_api_implementation_controller.dart';

class LoginDetailsScreen extends StatefulWidget {
  const LoginDetailsScreen({Key? key}) : super(key: key);

  @override
  State<LoginDetailsScreen> createState() => _LoginDetailsScreenState();
}

class _LoginDetailsScreenState extends State<LoginDetailsScreen> {
  @override
  void initState() {
    checkAccuracy(0.0, 0.0);

    final routineProvider =
        Provider.of<RoutinesProvider>(context, listen: false);
    final vehicleDetailsProvider =
        Provider.of<VehicleReadingsProvider>(context, listen: false);
    final loginProvider = Provider.of<LoginProvider>(context, listen: false);
    // newApiController.invoice(loginProvider.userDetails!.apiToken!);
    final imageUploadProvider =
        Provider.of<ImageUploadProvider>(context, listen: false);
    final dispenserChecksProvider =
        Provider.of<DispenserChecksProvider>(context, listen: false);

    getRoutineClickEvent(
        context, routineProvider, loginProvider, vehicleDetailsProvider);

    getRoutineDataEvent(context, loginProvider);

    // TODO: implement initState
    super.initState();
  }

  // final newApiController = Get.put(NewApiImplementationController());
  final TextEditingController odometerController = TextEditingController();
  final TextEditingController totalizerDuLeftController =
      TextEditingController();
  final TextEditingController totalizerDuRightController =
      TextEditingController();

  @override
  Widget build(BuildContext context) {
    final routineProvider = Provider.of<RoutinesProvider>(context);
    final vehicleDetailsProvider =
        Provider.of<VehicleReadingsProvider>(context);
    final loginProvider = Provider.of<LoginProvider>(context);
    final imageUploadProvider = Provider.of<ImageUploadProvider>(context);
    final dispenserChecksProvider =
        Provider.of<DispenserChecksProvider>(context);

    return WillPopScope(
      onWillPop: () async => false,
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
            SingleChildScrollView(
              child: Center(
                child: SingleChildScrollView(
                  physics: const NeverScrollableScrollPhysics(),
                  child: SafeArea(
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
                                  padding: const EdgeInsets.all(30),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const SizedBox(height: 10),
                                      const Center(
                                        child: TranslatedText(
                                          "Details",
                                          style: TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.w900,
                                          ),
                                        ),
                                      ),
                                      // ListView.builder(
                                      //   itemCount: routineProvider.routines.length,
                                      //     shrinkWrap: true,
                                      //     itemBuilder: (context,index){
                                      //   return Text(routineProvider.routines[index].otp.toString());
                                      // }),
                                      const SizedBox(height: 20),
                                      routineProvider.routines.isNotEmpty &&
                                              routineProvider.planDetails !=
                                                  null &&
                                              routineProvider.vehicleDetails !=
                                                  null &&
                                              routineProvider.productDetails !=
                                                  null
                                          ? Column(
                                              children: [
                                                TitleContent(
                                                    isBold: true,
                                                    title: 'Vehicle Reg No',
                                                    content: routineProvider
                                                        .vehicleDetails!
                                                        .vehicleRegNo),
                                                TitleContent(
                                                    title: 'Make',
                                                    content: routineProvider
                                                        .vehicleDetails!.make),
                                                TitleContent(
                                                    title: 'Model',
                                                    content: routineProvider
                                                        .vehicleDetails!.model),
                                                routineProvider
                                                            .planDetails?.id ==
                                                        1
                                                    ? TitleContent(
                                                        title: 'Tank Capacity',
                                                        content:
                                                            '${routineProvider.vehicleDetails!.tankCapacity} ')
                                                    : const IgnorePointer(),
                                                routineProvider
                                                            .planDetails?.id ==
                                                        1
                                                    ? TitleContent(
                                                        isBold: true,
                                                        title:
                                                            'Quantity Availaible',
                                                        content:
                                                            '${routineProvider.vehicleDetails!.availableQuantity.toStringAsFixed(2)} ')
                                                    : const IgnorePointer(),
                                                const Divider(),
                                                TitleContent(
                                                    isBold: true,
                                                    title: 'Product',
                                                    content: routineProvider
                                                        .productDetails!.name),
                                                const Divider(),
                                                TitleContent(
                                                    isBold: true,
                                                    title: 'Date',
                                                    content: DateFormat(
                                                            'dd MMM, yyyy')
                                                        .format(routineProvider
                                                            .planDetails!
                                                            .startDateTime)),
                                                TitleContent(
                                                    isBold: true,
                                                    title: 'Report Time',
                                                    content: DateFormat(
                                                            'hh : mm aa')
                                                        .format(routineProvider
                                                            .planDetails!
                                                            .startDateTime)),
                                                TitleContent(
                                                    isBold: true,
                                                    title: 'Current Time',
                                                    content: DateFormat(
                                                            'hh : mm aa')
                                                        .format(
                                                            DateTime.now())),
                                                const SizedBox(height: 10),
                                                DateTime.now()
                                                            .difference(
                                                                routineProvider
                                                                    .planDetails!
                                                                    .startDateTime)
                                                            .inMinutes >=
                                                        0
                                                    ? Container(
                                                        decoration: BoxDecoration(
                                                            color: red500,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5)),
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 5,
                                                                bottom: 5),
                                                        child: Center(
                                                          child: TranslatedText(
                                                            'You are ${DateTime.now().difference(routineProvider.planDetails!.startDateTime).inMinutes.toString()} mins late',
                                                            style:
                                                                const TextStyle(
                                                                    color: Colors
                                                                        .white),
                                                          ),
                                                        ),
                                                      )
                                                    : Container(
                                                        decoration: BoxDecoration(
                                                            color: green500,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        5)),
                                                        padding:
                                                            const EdgeInsets
                                                                .only(
                                                                top: 5,
                                                                bottom: 5),
                                                        child: Center(
                                                          child: TranslatedText(
                                                            'You are ${DateTime.now().difference(routineProvider.planDetails!.startDateTime).inMinutes.toString().substring(1)} mins early',
                                                            style: const TextStyle(
                                                                color:
                                                                    secondary500),
                                                          ),
                                                        ),
                                                      ),
                                              ],
                                            )
                                          : const Center(
                                              child: TranslatedText('No Data Found')),
                                      // const SizedBox(height: 10),
                                      // CustomButton(
                                      //   backgroundColor: Colors.orange,
                                      //     onTap: () => getRoutineClickEvent(
                                      //         context,
                                      //         routineProvider,
                                      //         loginProvider,
                                      //         vehicleDetailsProvider),
                                      //     title: "Get Routines"),
                                      const SizedBox(height: 10),
                                      routineProvider.routines.isNotEmpty
                                          ? CustomButton(
                                              onTap: () {
                                                // getPermissionForLocation(Permission.location,context);
                                                saveClickEvent(
                                                    loginProvider,
                                                    dispenserChecksProvider,
                                                    context);
                                              },
                                              // routineProvider.productDetails?.id != 1
                                              //     ?

                                              //       :
                                              // startTripClickEvent(
                                              //     context,
                                              //     vehicleDetailsProvider,
                                              //     loginProvider,
                                              //     imageUploadProvider),
                                              // onTap: routineProvider.productDetails?.id == 1 ? () => startTripClickEvent(
                                              //     context,
                                              //     vehicleDetailsProvider,
                                              //     loginProvider,
                                              //     imageUploadProvider) : (){
                                              //
                                              //   Navigator.push(
                                              //     context,
                                              //     MaterialPageRoute(
                                              //       builder: (context) => const HomeScreen(),
                                              //     ),
                                              //   );
                                              // },
                                              textColor: white500,
                                              backgroundColor: secondary500,
                                              splashColor: primary500,
                                              title: "Start Trip",
                                            )
                                          : const SizedBox.shrink(),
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
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void saveClickEvent(
      LoginProvider loginProvider,
      DispenserChecksProvider dispenserChecksProvider,
      BuildContext context) async {
    loginProvider.changeSessionStage(sessionStage: SessionStage.dashboard);
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (context) => const HomeScreen()));
  }

  void startTripClickEvent(
      BuildContext context,
      VehicleReadingsProvider vehicleReadingsProvider,
      LoginProvider loginProvider,
      ImageUploadProvider imageUploadProvider) {
    vehicleReadingsProvider.vehicleReadings = VehicleReadings();
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return CustomAlertDialog(
          // imageContent: 'Kindly upload the image of the odometer & totalizer',
          isOdometer: true,
          odometerController: odometerController,
          isTotalizer: true,
          // isImage: true,
          // onTapImage: (imageList) {
          //   debugPrint(imageList.length.toString());
          //   vehicleReadingsProvider.vehicleReadings?.imageDetailsList =
          //       imageList;
          // },
          totalizerDuLeftController: totalizerDuLeftController,
          totalizerDuRightController: totalizerDuRightController,
          // onTapSave: (){
          //
          //   odometerController.value.text.isNotEmpty == true ? navigateToNextScreen(context) : showSnackBar(
          //                 context: context, message: 'Enter Odometer Reading');
          // },
          onTapSave: () async {
            final odometerReading =
                double.tryParse(odometerController.text.toString());
            final totalizerLeftReading =
                double.tryParse(totalizerDuLeftController.text.toString());
            // final totalizerRightReading =
            //     double.tryParse(totalizerDuRightController.text.toString());
            if (
                // vehicleReadingsProvider
                //         .vehicleReadings!.imageDetailsList.isNotEmpty &&
                odometerReading != null && totalizerLeftReading != null
                //     &&
                // totalizerRightReading != null
                ) {
              vehicleReadingsProvider.vehicleReadings!.odometer =
                  odometerReading;
              vehicleReadingsProvider.vehicleReadings!.totalizeDuLeft =
                  totalizerLeftReading;
              // vehicleReadingsProvider.vehicleReadings!.totalizeDuRight =
              //     totalizerRightReading;
              // bool isUploaded = false;
              // for (ImageDetails imageDetails in vehicleReadingsProvider
              //     .vehicleReadings!.imageDetailsList) {
              //   int? imageId =
              //       await imageUploadProvider.eitherFailureOrUploadImage(
              //           imagePath: imageDetails.imagePath!,
              //           apiToken: loginProvider.userDetails!.apiToken!);
              //   if (imageId != null) {
              //     imageDetails.imageId = imageId;
              //   } else {
              //     isUploaded = false;
              //     break;
              //   }
              //   isUploaded = true;
              // }
              // if (isUploaded) {
              //   await vehicleReadingsProvider
              //       .eitherFailureOrPostVehicleDetails(
              //           apiToken: loginProvider.userDetails!.apiToken!)
              //       .then((value) {
              //     loginProvider.changeSessionStage(
              //         sessionStage: SessionStage.vehicleChecks);
              //     navigateToNextScreen(context);
              //   });
              // } else {
              //   showSnackBar(
              //       context: context, message: 'Error in uploading data');
              // }
              await vehicleReadingsProvider
                  .eitherFailureOrPostVehicleDetails(
                      apiToken: loginProvider.userDetails!.apiToken!)
                  .then((value) {
                loginProvider.changeSessionStage(
                    sessionStage: SessionStage.vehicleChecks);
                navigateToNextScreen(context);
              });
            }
            // else {
            //   showSnackBar(
            //       context: context, message: 'All fields are mandatory');
            // }
          },
          onTapCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  void getRoutineDataEvent(BuildContext context, LoginProvider provider) async {
    final isDone = await provider.getRoutineData(
        apiToken: provider.userDetails?.apiToken ?? "");
    if (!isDone) {
      showDialog(
        context: context,
        builder: (context) =>
            FailureDialog(content: provider.failure!.errorMessage!.toString()),
      );
    }
  }

  void getRoutineClickEvent(
      BuildContext context,
      RoutinesProvider routineProvider,
      LoginProvider loginProvider,
      VehicleReadingsProvider vehicleDetailsProvider) async {
    debugPrint(loginProvider.userDetails.toString());
    final isSuccess = await routineProvider.eitherFailureOrGetRoutines(
        apiToken: loginProvider.userDetails?.apiToken ?? "");
    print('login data$isSuccess');
    if (!isSuccess) {
      showDialog(
        context: context,
        builder: (context) => FailureDialog(
            content: routineProvider.failure!.errorMessage!.toString()),
      );
    }
  }

  void navigateToNextScreen(BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (context) => const DispenserChecksScreen(),
      // builder: (context) => const VehicleChecksScreen(),
    ));
  }
}

Future<void> getPermissionForLocation(
    Permission permission, BuildContext context) async {
  final status = await permission.request();
  if (status == false) {
    _locationPermissionDialog();
  }
}
/*
void _locationPermissionDialog() {
  Fluttertoast.showToast(
    msg: "location services are disabled",
    toastLength: Toast.LENGTH_LONG,
    gravity: ToastGravity.CENTER,
    timeInSecForIosWeb: 1,
    backgroundColor: Colors.yellow,
    textColor: Colors.black,
    fontSize: 16.0,
  );
}*/

Future<void> _locationPermissionDialog() async {
  await TMsg.toast('location services are disabled');
}
