import 'package:atd/features/login_feature/data/models/session_stage.dart';
import 'package:atd/features/login_feature/display/pages/login_details_screen.dart';
import 'package:atd/features/login_feature/display/provider/login_provider.dart';
import 'package:atd/utils/utils_export.dart';
import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:provider/provider.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:atd/utils/qr_screen.dart';
import '../../../../utils/widgets/failure_dialog.dart';
import '../../../image_upload_feature/display/providers/image_upload_provider.dart';
import '../../../routine_feature/display/providers/routines_provider.dart';
import '../../../vehicle_readings_feature/display/providers/vehicle_details_provider.dart';
import '../../data/models/user_details.dart';
import 'package:atd/i18n/language_button.dart';
import 'package:atd/i18n/translated_widgets.dart';


class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final phoneNoController = TextEditingController();
  final vehicleRegNoController = TextEditingController();

  final otpController = TextEditingController();
  bool isFinished = false;

  @override
  void initState() {
    // TODO: implement initState
    getPermissionForLocation(Permission.location, context);
    super.initState();
  }
  // @override
  // void dispose() {
  //   final loginProvider = Provider.of<LoginProvider>(context,listen: false);
  //   loginProvider.startOtpTimer(sec: 0);
  //
  //   // TODO: implement dispose
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    final loginProvider = Provider.of<LoginProvider>(context);
    final routineProvider = Provider.of<RoutinesProvider>(context);
    final vehicleDetailsProvider =
    Provider.of<VehicleReadingsProvider>(context);
    final imageUploadProvider = Provider.of<ImageUploadProvider>(context);

    return WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        body: Stack(
          children: [
            const CustomBackground(),
            // 👇 NEW: language picker
            SafeArea(
              child: Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: LanguageButton(),
                ),
              ),
            ),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 10, right: 10, top: 10, bottom: 10),
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 40, right: 40),
                          child: Image.asset(
                            "$imagesPath/fulize_mm_logo.png",
                            fit: BoxFit.cover,
                            height: 100,
                            width: 100,
                          ),
                        ),
                        Card(
                          color: white500,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30)),
                          child: Padding(
                            padding: const EdgeInsets.all(30),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const SizedBox(height: 10),
                                const Center(
                                  child: TranslatedText(
                                    "Login",
                                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900),
                                  ),
                                ),

                                const SizedBox(height: 20),
                                /*  CustomTextField(
                                  controller: phoneNoController,
                                  hintText: "Phone No",
                                  isNumber: true,
                                  maxLength: 9,
                                ),*/
                                // Phone No
                                TranslatedStringBuilder(
                                  source: "Phone No",
                                  builder: (t) => CustomTextField(
                                    controller: phoneNoController,
                                    hintText: t,
                                    isNumber: true,
                                    maxLength: 9,
                                  ),
                                ),

                                const SizedBox(height: 10),
                                // Vehicle Reg No + "OR"
                                Row(
                                  children: [
                                    Expanded(
                                      child: TranslatedStringBuilder(
                                        source: "Vehicle Reg No",
                                        builder: (t) => CustomTextField(
                                          controller: vehicleRegNoController,
                                          hintText: t,
                                        ),
                                      ),
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 10),
                                      child: TranslatedText("OR"),
                                    ),
                                    IconButton(
                                      onPressed: () async {
                                        final status = await Permission.camera.request();
                                        if (status.isGranted) {
                                          if (!mounted) return;
                                          final scanned = await Navigator.of(context).push<String>(
                                            MaterialPageRoute(builder: (_) => const QRScanner()),
                                          );
                                          if (scanned != null && scanned.isNotEmpty) {
                                            vehicleRegNoController.text = scanned;
                                          }
                                        } else if (status.isPermanentlyDenied) {
                                          await openAppSettings();
                                        } else {
                                          if (!mounted) return;
                                          // message also auto re-translates
                                          TranslatedStringBuilder(
                                            source: 'Camera permission denied',
                                            builder: (msg) {
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
                                              return const SizedBox.shrink();
                                            },
                                          );
                                        }
                                      },
                                      icon: const Icon(Icons.qr_code_scanner_rounded, color: Colors.black),
                                    ),
                                  ],
                                ),


                                /*  Row(
                                  children: [
                                    Expanded(
                                        child: CustomTextField(
                                            controller: vehicleRegNoController,
                                            hintText: "Vehicle Reg No")),
                                    const Padding(
                                      padding:
                                          EdgeInsets.only(left: 10, right: 10),
                                      child: Text("OR"),
                                    ),
                                    IconButton(
                                        style: const ButtonStyle(),
                                        onPressed: () async {
                                          // Request camera permission then navigate to scanner
                                          final status =
                                              await Permission.camera.request();
                                          if (status.isGranted) {
                                            if (!mounted) return;
                                            final scanned =
                                                await Navigator.of(context)
                                                    .push<String>(
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    const QRScanner(),
                                              ),
                                            );
                                            if (scanned != null &&
                                                scanned.isNotEmpty) {
                                              vehicleRegNoController.text =
                                                  scanned;
                                            }
                                          } else if (status
                                              .isPermanentlyDenied) {
                                            // Offer to open app settings
                                            await openAppSettings();
                                          } else {
                                            if (!mounted) return;
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              const SnackBar(
                                                  content: Text(
                                                      'Camera permission denied')),
                                            );
                                          }
                                        },
                                        icon: const Icon(
                                          Icons.qr_code_scanner_rounded,
                                          color: Colors.black,
                                        )),
                                  ],
                                ),*/
                                const SizedBox(height: 10),
                                // OTP + Get OTP button (use translated text only when timer not active)
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: TranslatedStringBuilder(
                                        source: "OTP",
                                        builder: (t) => CustomTextField(
                                          controller: otpController,
                                          hintText: t,
                                          isNumber: true,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      flex: 1,
                                      child: TranslatedStringBuilder(
                                        source: "Get OTP",
                                        builder: (text) => CustomButton(
                                          isSmall: false,
                                          onTap: () {
                                            getOtpClickEvent(
                                              context: context,
                                              phoneNo: phoneNoController.text,
                                              vehicleRegNo: vehicleRegNoController.text,
                                              provider: loginProvider,
                                            );
                                          },
                                          backgroundColor: loginProvider.isTimerActive ? white300 : primary500,
                                          title: loginProvider.isTimerActive ? loginProvider.otpTitle : text,
                                          isEnable: loginProvider.isTimerActive == false,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),


                                /* Row(
                                  children: [
                                    Expanded(
                                        flex: 2,
                                        child: CustomTextField(
                                          controller: otpController,
                                          hintText: "OTP",
                                          isNumber: true,
                                        )),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Expanded(
                                        flex: 1,
                                        child: CustomButton(
                                          isSmall: false,
                                          onTap: () {
                                            getOtpClickEvent(
                                                context: context,
                                                phoneNo: phoneNoController.text,
                                                vehicleRegNo:
                                                    vehicleRegNoController.text,
                                                provider: loginProvider);
                                            // getRoutineClickEvent(
                                            //     context,
                                            //     routineProvider,
                                            //     loginProvider,
                                            //     vehicleDetailsProvider);
                                          },
                                          backgroundColor:
                                              loginProvider.isTimerActive
                                                  ? white300
                                                  : primary500,
                                          title: loginProvider.otpTitle,
                                          isEnable:
                                              loginProvider.isTimerActive ==
                                                  false,
                                        )),
                                  ],
                                ),*/
                                const SizedBox(height: 5),
                                loginProvider.response.isEmpty
                                    ? const SizedBox.shrink()
                                    : TranslatedText(loginProvider.response),
                                const SizedBox(height: 5),
                                // "Log in" button
                                TranslatedStringBuilder(
                                  source: "Log in",
                                  builder: (t) => CustomButton(
                                    isSmall: false,
                                    onTap: () {
                                      loginClickEvent(
                                        context: context,
                                        phoneNo: phoneNoController.text,
                                        vehicleRegNo: vehicleRegNoController.text,
                                        otp: otpController.text,
                                        provider: loginProvider,
                                      );
                                    },
                                    title: t,
                                    backgroundColor: Colors.orange,
                                    splashColor: primary500,
                                    textColor: Colors.white,
                                  ),
                                ),


                                /* CustomButton(
                                  isSmall: false,
                                  onTap: () {
                                    loginClickEvent(
                                      context: context,
                                      phoneNo: phoneNoController.text,
                                      vehicleRegNo: vehicleRegNoController.text,
                                      otp: otpController.text,
                                      provider: loginProvider,
                                    );
                                    // loginProvider.startOtpTimer(sec: 0);
                                  },
                                  title: "Log in",
                                  backgroundColor: Colors.orange,
                                  splashColor: primary500,
                                  textColor: Colors.white,
                                ),*/
                                /* Center(
                                  child: SwipeableButtonView(
                                    buttonText: 'LOGIN',
                                    buttonWidget: const Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      color: secondary500,
                                    ),
                                    activeColor: secondary500,
                                    isFinished: isFinished,
                                    onWaitingProcess: () {
                                      Future.delayed(const Duration(seconds: 2),
                                          () {
                                        setState(() {
                                          isFinished = true;
                                        });
                                      });
                                    },
                                    onFinish: () async {
                                      Navigator.of(context)
                                          .push(MaterialPageRoute(
                                        builder: (context) =>
                                            const HomeScreen(),
                                      ));
                                      //TODO: For reverse ripple effect animation
                                      setState(() {
                                        isFinished = false;
                                      });
                                      setState(() {
                                        loginClickEvent(
                                          context: context,
                                          phoneNo: phoneNoController.text,
                                          vehicleRegNo:
                                              vehicleRegNoController.text,
                                          otp: otpController.text,
                                          provider: loginProvider,
                                        );
                                        isFinished = false;
                                      });
                                    },
                                  ),
                                ), */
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

  void loginClickEvent({
    required BuildContext context,
    required String phoneNo,
    required String vehicleRegNo,
    required String otp,
    required LoginProvider provider,
  }) async {
    final deviceName = await DeviceInfoPlugin()
        .deviceInfo
        .then((info) => info.data['product'].toString());
    //todo verify otp and add the api key
    provider.userDetails = UserDetails(
        phoneNo: phoneNo,
        vehicleRegNo: vehicleRegNo,
        dateTime: DateTime.now(),
        otp: otp,
        deviceName: deviceName);

    await provider.eitherFailureOrPutOtp().whenComplete(() {
      if (provider.userDetails != null && provider.failure == null) {
        provider.userDetails?.sessionStage = SessionStage.loginDetails;
        provider.changeSessionStage(sessionStage: SessionStage.loginDetails);

        provider.isTimerActive = false;

        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => const LoginDetailsScreen(),
        ));
      }
    });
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

  void getOtpClickEvent(
      {required BuildContext context,
        required phoneNo,
        required vehicleRegNo,
        required LoginProvider provider}) async {
    provider.userDetails = UserDetails(
      phoneNo: phoneNo,
      vehicleRegNo: vehicleRegNo,
      dateTime: DateTime.now(),
    );
    await provider.eitherFailureOrGetOtp();
  }
}
