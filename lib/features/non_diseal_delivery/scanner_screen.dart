import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../i18n/translated_widgets.dart';
import '../../utils/palette.dart';
import '../../utils/widgets/custom_background.dart';
import '../../utils/widgets/custom_button.dart';
import '../../utils/widgets/mobile_simple_scanner.dart';
import '../image_upload_feature/display/providers/image_upload_provider.dart';
import '../login_feature/data/models/session_stage.dart';
import '../login_feature/display/provider/login_provider.dart';
import '../routine_feature/display/providers/routines_provider.dart';
import '../vehicle_readings_feature/display/providers/vehicle_details_provider.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  String _scanBarCodeResult = '';

  @override
  Widget build(BuildContext context) {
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
          SingleChildScrollView(
            physics: NeverScrollableScrollPhysics(),
            child: SafeArea(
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
                          padding: EdgeInsets.all(30),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ElevatedButton(
                                  onPressed: ScanBarCodeNormal,
                                  child: TranslatedText("Start Barcode scanner")),
                              // ElevatedButton(
                              //     onPressed: scnQr,
                              //     child: Text("Start or  scann Qr")),
                              // ElevatedButton(
                              //     onPressed: startBarcodeStream,
                              //     child: Text("Start Barcode Scan stream")),
                              TranslatedText("BarCode result $_scanBarCodeResult"),
                              TranslatedText("Product Matched As per order"),
                              TranslatedText("223"),
                              TranslatedText("Lpg 38 kg"),
                              TranslatedText("1 Nos"),
                              CustomButton(onTap: (){}, title: 'Print POD',backgroundColor: Colors.red,)
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

/*
  void startBarcodeStream() async {
    FlutterBarcodeScanner.getBarcodeStreamReceiver("ff666#", "cancel", true, ScanMode.BARCODE)?.listen((event) { });

  }

  void scnQr() async {

    String barcodeScanResults;
    try {
      barcodeScanResults = await FlutterBarcodeScanner.scanBarcode(
        "#ff6666",
        "cancel",
        true,
        ScanMode.BARCODE,
      );
    } on PlatformException {
      barcodeScanResults = "Failed to get Platform version";
    }

    setState(() {
      _scanBarCodeResult = barcodeScanResults;
    });



  }

  void ScanBarCodeNormal() async {
    String barcodeScanResults;
    try {
      barcodeScanResults = await FlutterBarcodeScanner.scanBarcode(
        "#ff6666",
        "cancel",
        true,
        ScanMode.QR,
      );
    } on PlatformException {
      barcodeScanResults = "Failed to get Platform version";
    }

    setState(() {
      _scanBarCodeResult = barcodeScanResults;
    });
  }*/

  void startBarcodeStream() async {
    scnQr();
  }

  void scnQr() async {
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
