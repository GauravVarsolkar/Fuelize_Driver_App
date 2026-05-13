import 'dart:io';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';


import '../../i18n/translated_widgets.dart';
/// A minimal full-screen scanner using mobile_scanner that
/// pops the first detected code as a String result.
/// Returns '-1' if the user cancels (back button).
class MobileSimpleScannerPage extends StatefulWidget {
  const MobileSimpleScannerPage({super.key});

  @override
  State<MobileSimpleScannerPage> createState() =>
      _MobileSimpleScannerPageState();
}

class _MobileSimpleScannerPageState extends State<MobileSimpleScannerPage> {
  final MobileScannerController _controller = MobileScannerController(
    detectionSpeed: DetectionSpeed.noDuplicates,
    facing: CameraFacing.back,
    torchEnabled: false,
  );
  bool _popped = false;
  bool _torchOn = false; // local UI state only

  @override
  void initState() {
    super.initState();
  }

  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      _controller.stop();
      _controller.start();
    } else if (Platform.isIOS) {
      _controller.start();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture cap) {
    if (_popped) return;
    final codes = cap.barcodes;
    if (codes.isEmpty) return;
    final value = codes.first.rawValue;
    if (value == null || value.isEmpty) return;
    _popped = true;
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const TranslatedText('Scan', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            onPressed: () async {
              await _controller.toggleTorch();
              if (!mounted) return;
              setState(() => _torchOn = !_torchOn);
            },
            icon: Icon(_torchOn ? Icons.flash_on : Icons.flash_off,
                color: Colors.white),
          ),
          IconButton(
            onPressed: () async => _controller.switchCamera(),
            icon: const Icon(Icons.cameraswitch_rounded, color: Colors.white),
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: MobileScanner(
              controller: _controller,
              onDetect: _onDetect,
            ),
          ),
          // simple square overlay
          Center(
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.redAccent, width: 3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
