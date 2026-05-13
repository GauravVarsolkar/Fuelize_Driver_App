import 'dart:ffi';

import 'package:atd/utils/utils_export.dart';
import 'package:fbroadcast/fbroadcast.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../main.dart';
import '../../../../../utils/palette.dart';
import '../../../../../utils/widgets/custom_background.dart';
import '../../../../../utils/widgets/custom_button.dart';
import '../../../../../utils/widgets/custom_text_field.dart';
import '../../providers/routines_provider.dart';
import 'delivery_screen.dart';
import '../../../../../i18n/language_memory.dart';
import '../../../../../i18n/translated_widgets.dart';

class DispensingScreen extends StatefulWidget {
  const DispensingScreen({super.key, this.quantity, this.orderId, this.otp});

  final int? quantity;
  final int? orderId;
  final int? otp;

  @override
  State<DispensingScreen> createState() => _DispensingScreenState();
}

final OtpController = TextEditingController();

class _DispensingScreenState extends State<DispensingScreen> {
  @override
  void initState() {
    FBroadcast.instance().register("com.bjw.ComAssistantUSB.notifyComplete",
        (value, callback) {
      var data = value;
      navigatorKey.currentState?.pushNamed('/delivery_screen');
    });

    super.initState();
  }

  @override
  void dispose() {
    FBroadcast.instance().unregister(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final routineProvider = Provider.of<RoutinesProvider>(context);
    return Scaffold(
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
                        padding: const EdgeInsets.all(8.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(height: 15),
                            Center(
                              child: TranslatedText(
                                "Start Dispensing",
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
////Amita
                            // Text(
                            //   "OTP",
                            //   style: TextStyle(fontWeight: FontWeight.bold),
                            // ),
//Amita
                            TranslatedText(
                              "OTP",
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),

                            TranslatedText(widget.otp.toString()),

                            // ListView.builder(
                            //     shrinkWrap: true,
                            //     itemCount: routineProvider.routines.length,
                            //     itemBuilder: (context,index){
                            //       return routineProvider.routines[index].otp != null ? Text(routineProvider.routines[index].otp.toString()) : const IgnorePointer();
                            //     }),

                            const SizedBox(
                              height: 10,
                            ),

                            const Padding(
                              padding: EdgeInsets.only(left: 18, top: 5),
                              child: TranslatedText(
                                "Please Enter the otp",
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                            // Text(widget.quantity.toString()),

                            const SizedBox(
                              height: 3,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomTextField(
                                isNumber: true,
                                controller: OtpController,
                                hintText: "Enter Otp",
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: CustomButton(
                                onTap: () {

                                  if(OtpController.text.isEmpty){
                                    showSnackBar(context: context, message: "Please enter OTP");
                                    return;
                                  }
                                  if(OtpController.text !=  widget.otp.toString()){
                                    showSnackBar(context: context, message: "Wrong OTP");
                                    return;
                                  }
                                  int value =
                                      int.tryParse(OtpController.text) ?? 0;
                                  openMduApp(widget.orderId ?? 0,
                                      widget.quantity ?? 0, value, 0).then((value) => OtpController.clear());

                                  Navigator.pop(context);
                                },
                                backgroundColor: Colors.red,
                                title: "Start Dispensing",
                              ),
                            )
                          ],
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

 /* Future<void> openMduApp(
      int orderId, int orderQuantity, int otp, int rfId) async
  {
    // Replace "exampleapp://" with the actual deep link or scheme of the app you want to open
    final String deepLink =
        "csi://app/EastmanDecantActivity?order_no=$orderId&order_qty=$orderQuantity&otp=$otp&rfid_tag=$rfId";
    //"csiparcel://app/EastmanDecantActivity?order_no=$orderId&order_qty=$orderQuantity&otp=$otp&rfid_tag=$rfId";

    print(deepLink);

    // Check if the app is installed
    if (await canLaunchUrl(Uri.parse(deepLink))) {
      // Use the deep link to open the app
      await launchUrl(Uri.parse(deepLink));
    } else {
      // If the app is not installed, provide a fallback (e.g., redirect to app store)
      // For simplicity, this example redirects to the Play Store on Android
      await launchUrl(Uri.parse(""));
    }
  }*/
  Future<void> openMduApp(int orderId, int orderQuantity, int otp, int rfId) async {
    // read the currently selected language (defaults to 'en' per your class)

    final String lang = LanguageMemory.current;

    print("languagesfty="+lang);

    // keep your existing scheme/host/path; only append &lang=
    final String deepLink =
        "csi://app/EastmanDecantActivity"
        "?order_no=$orderId"
        "&order_qty=$orderQuantity"
        "&otp=$otp"
        "&rfid_tag=$rfId"
        "&lang=$lang";

    print(deepLink);

    if (await canLaunchUrl(Uri.parse(deepLink))) {
      await launchUrl(Uri.parse(deepLink));
    } else {
      await launchUrl(Uri.parse("")); // your fallback stays as-is
    }

  }
}
