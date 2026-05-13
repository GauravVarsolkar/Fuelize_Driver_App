// //qr_screen.dart
// import 'dart:io';

// import 'package:atd/utils/helper.dart';
// import 'package:atd/utils/palette.dart';
// import 'package:flutter/material.dart';
// import 'package:qr_code_scanner/qr_code_scanner.dart';

// class QRScanner extends StatefulWidget {
//   const QRScanner({Key? key}) : super(key: key);

//   @override
//   State<QRScanner> createState() => _QRScannerState();
// }

// class _QRScannerState extends State<QRScanner> {
//   Barcode? result;
//   QRViewController? controller;
//   final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');
//   bool isflash = false;
//   // In order to get hot reload to work we need to pause the camera if the platform
//   // is android, or resume the camera if the platform is iOS.
//   @override
//   void reassemble() {
//     super.reassemble();
//     // Avoid duplicate resume calls; guard null controller
//     if (Platform.isAndroid) {
//       controller?.pauseCamera();
//       controller?.resumeCamera();
//     } else if (Platform.isIOS) {
//       controller?.resumeCamera();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Keep behavior: if controller exists and not flashing, ensure camera active
//     if (controller != null && mounted && !isflash) {
//       controller?.pauseCamera();
//       controller?.resumeCamera();
//     }

//     return Scaffold(
//       body: Stack(
//         children: <Widget>[
//           _buildQrView(context),
//           Column(
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: <Widget>[
//               // if (result != null)
//               //   Text(
//               //     'Barcode Type: ${describeEnum(result!.format)}   Data: ${result!.code}',
//               //     style: const TextStyle(color: Colors.white),
//               //   )
//               // else
//               //   const Text('Scan a code'),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 children: <Widget>[
//                   GestureDetector(
//                     onTap: () async {
//                       isflash = !isflash;
//                       await controller?.toggleFlash();
//                       if (mounted) setState(() {});
//                     },
//                     child: Container(
//                       margin: const EdgeInsets.all(8),
//                       child: FutureBuilder(
//                         future: controller?.getFlashStatus(),
//                         builder: (context, snapshot) {
//                           return snapshot.data == false
//                               ? const Icon(
//                                   Icons.flash_off,
//                                   color: Colors.white,
//                                 )
//                               : const Icon(Icons.flash_on, color: Colors.white);
//                         },
//                       ),
//                     ),
//                   ),
//                   GestureDetector(
//                     onTap: () async {
//                       await controller?.flipCamera();
//                       if (mounted) setState(() {});
//                     },
//                     child: Container(
//                       margin: const EdgeInsets.all(8),
//                       child: FutureBuilder(
//                         future: controller?.getCameraInfo(),
//                         builder: (context, snapshot) {
//                           if (snapshot.data != null) {
//                             return const Icon(Icons.cameraswitch_rounded,
//                                 color: Colors.white);
//                           } else {
//                             return const SizedBox();
//                           }
//                         },
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             ],
//           )
//         ],
//       ),
//     );
//   }

//   Widget _buildQrView(BuildContext context) {
//     var scanArea = (MediaQuery.of(context).size.width < 400 ||
//             MediaQuery.of(context).size.height < 400)
//         ? 230.0
//         : 330.0;
//     return QRView(
//       key: qrKey,
//       onQRViewCreated: _onQRViewCreated,
//       overlay: QrScannerOverlayShape(
//           borderColor: red500,
//           borderRadius: 2,
//           borderLength: 35,
//           borderWidth: 6,
//           cutOutSize: scanArea),
//       onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
//     );
//   }

//   void _onQRViewCreated(QRViewController controller) {
//     // Preserve logic but guard setState with mounted
//     if (mounted) {
//       setState(() {
//         this.controller = controller;
//       });
//     } else {
//       this.controller = controller;
//     }
//     controller.scannedDataStream.listen((scanData) {
//       if (scanData.code != null) {
//         showSnackBar(context: context, message: scanData.code.toString());
//       }
//       if (mounted) {
//         setState(() {
//           result = scanData;
//         });
//       } else {
//         result = scanData;
//       }
//     });
//   }

//   void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
//     debugPrint('${DateTime.now().toIso8601String()}_onPermissionSet $p');
//     if (!p) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text('no Permission')),
//       );
//     }
//   }

//   @override
//   void dispose() {
//     controller?.dispose();
//     super.dispose();
//   }
// }
// qr_screen.dart
import 'dart:io';

import 'package:atd/utils/helper.dart';
import 'package:atd/utils/palette.dart';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../i18n/translated_widgets.dart';

class QRScanner extends StatefulWidget {
  const QRScanner({Key? key}) : super(key: key);

  @override
  State<QRScanner> createState() => _QRScannerState();
}

class _QRScannerState extends State<QRScanner> {
  Barcode? result; // keep your result var
  final MobileScannerController controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
  bool isflash = false;

  @override
  void reassemble() {
    super.reassemble();
    // Preserve your platform behavior
    if (Platform.isAndroid) {
      controller.stop();
      controller.start();
    } else if (Platform.isIOS) {
      controller.start();
    }
  }

  @override
  Widget build(BuildContext context) {
    final scanArea = (MediaQuery.of(context).size.width < 400 ||
        MediaQuery.of(context).size.height < 400)
        ? 230.0
        : 330.0;

    return Scaffold(
      body: Stack(
        children: <Widget>[
          _buildQrView(context, scanArea),
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: <Widget>[
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: <Widget>[
                  // FLASH TOGGLE (preserve your GestureDetector + icons)
                  GestureDetector(
                    onTap: () async {
                      isflash = !isflash;
                      await controller.toggleTorch();
                      if (mounted) setState(() {});
                    },
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      child: ValueListenableBuilder<MobileScannerState>(
                        valueListenable: controller,
                        builder: (context, state, _) {
                          final on = state.torchState == TorchState.on;
                          return Icon(
                            on ? Icons.flash_on : Icons.flash_off,
                            color: Colors.white,
                          );
                        },
                      ),
                    ),
                  ),
                  // CAMERA SWITCH (preserve your GestureDetector + icon logic)
                  GestureDetector(
                    onTap: () async {
                      await controller.switchCamera();
                      if (mounted) setState(() {});
                    },
                    child: Container(
                      margin: const EdgeInsets.all(8),
                      child: ValueListenableBuilder<MobileScannerState>(
                        valueListenable: controller,
                        builder: (context, state, _) {
                          // show icon when initialized (roughly your old "has camera info")
                          if (state.isInitialized) {
                            return const Icon(
                              Icons.cameraswitch_rounded,
                              color: Colors.white,
                            );
                          }
                          return const SizedBox();
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context, double scanArea) {
    return Stack(
      children: [
        // Camera preview
        Positioned.fill(
          child: MobileScanner(
            controller: controller,
            onDetect: (capture) {
              final codes = capture.barcodes;
              if (codes.isEmpty) return;

              final code = codes.first.rawValue ?? '';
              if (code.isNotEmpty) {
                showSnackBar(context: context, message: code);
                // Return the code to previous screen and close scanner once
                Navigator.of(context).pop(code);
              }

              // keep your result assignment semantics
              if (mounted) {
                setState(() {
                  result = codes.first;
                });
              } else {
                result = codes.first;
              }
            },
            // Removed unsupported onPermissionSet parameter
            errorBuilder: (context, error, child) {
              // fallback similar to your snackbar
              if (error.errorCode == MobileScannerErrorCode.permissionDenied) {
                return const Center(
                  child: TranslatedText('no Permission',
                      style: TextStyle(color: Colors.white)),
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ),
        // Overlay mimicking your QrScannerOverlayShape
        Center(
          child: Container(
            width: scanArea,
            height: scanArea,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: red500, width: 6),
            ),
          ),
        ),
      ],
    );
  }

  void _onPermissionSet(
      BuildContext context,
      MobileScannerController ctrl,
      bool permitted,
      ) {
    if (!permitted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: TranslatedText('no Permission')),
      );
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
}
