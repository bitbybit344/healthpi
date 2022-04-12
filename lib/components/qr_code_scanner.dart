import 'dart:developer';
import 'dart:ffi';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class QRViewExample extends StatefulWidget {
  const QRViewExample({Key? key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _QRViewExampleState();
}

class _QRViewExampleState extends State<QRViewExample> {
  Barcode? result;
  QRViewController? controller;
  Map<bool, IconData> flashMode = {
    false: Icons.flash_on,
    true: Icons.flash_off,
  };
  Map<bool, IconData> cameraView = {
    false: Icons.camera_front_outlined,
    true: Icons.camera_rear_outlined,
  };
  bool flashModeInt = false;
  bool cameraViewInt = true;
  final GlobalKey qrKey = GlobalKey(debugLabel: 'QR');

  // In order to get hot reload to work we need to pause the camera if the platform
  // is android, or resume the camera if the platform is iOS.
  @override
  void reassemble() {
    super.reassemble();
    if (Platform.isAndroid) {
      controller!.pauseCamera();
    }
    controller!.resumeCamera();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () async {
              await controller?.toggleFlash();
              setState(() {
                flashModeInt = !flashModeInt;
              });
            },
            icon: Icon(
              flashMode[flashModeInt],
              color: Color.fromRGBO(48, 71, 94, 100),
            ),
          ),
          IconButton(
            onPressed: () async {
              await controller?.flipCamera();
              setState(() {
                cameraViewInt = !cameraViewInt;
              });
            },
            icon: Icon(cameraView[cameraViewInt]),
            color: Color.fromRGBO(48, 71, 94, 100),
          )
        ],
        leading: IconButton(
            onPressed: () {}, icon: Icon(Icons.chevron_left_rounded)),
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Column(
        children: <Widget>[
          Text(
            "Scanner",
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w700,
              fontSize: 30,
              color: Color.fromRGBO(48, 71, 94, 100),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            "Scan QR Code to get old \nprescriptions ",
            textAlign: TextAlign.center,
            style: GoogleFonts.poppins(
              fontWeight: FontWeight.w400,
              fontSize: 19,
              color: Color.fromRGBO(48, 71, 94, 100),
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Container(
            width: 400,
            height: 400,
            child: _buildQrView(context),
          ),
          // Expanded(flex: 1, child: _buildQrView(context)),
        ],
      ),
    );
  }

  Widget _buildQrView(BuildContext context) {
    // For this example we check how width or tall the device is and change the scanArea and overlay accordingly.
    var scanArea = (MediaQuery.of(context).size.width < 200 ||
            MediaQuery.of(context).size.height < 400)
        ? 150.0
        : 300.0;
    // To ensure the Scanner view is properly sizes after rotation
    // we need to listen for Flutter SizeChanged notification and update controller
    return QRView(
      key: qrKey,
      onQRViewCreated: _onQRViewCreated,
      overlay: QrScannerOverlayShape(
          borderColor: Colors.orange.shade600,
          borderRadius: 10,
          borderLength: 40,
          borderWidth: 20,
          cutOutSize: scanArea),
      onPermissionSet: (ctrl, p) => _onPermissionSet(context, ctrl, p),
    );
  }

  void _onQRViewCreated(QRViewController controller) {
    setState(() {
      this.controller = controller;
    });
    controller.scannedDataStream.listen((scanData) {
      setState(() {
        result = scanData;
      });
    });
  }

  void _onPermissionSet(BuildContext context, QRViewController ctrl, bool p) {
    log('${DateTime.now().toIso8601String()}_onPermissionSet $p');
    if (!p) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('no Permission')),
      );
    }
  }

  @override
  void dispose() {
    controller?.dispose();
    super.dispose();
  }
}
