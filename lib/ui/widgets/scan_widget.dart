import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:provider/provider.dart';

import '../../controller/scan_repository.dart';
import 'assignedassets_widget.dart';


class QrCodeScreen extends StatefulWidget {
  const QrCodeScreen({super.key});

  @override
  _BarcodeScannerWithOverlayState createState() =>
      _BarcodeScannerWithOverlayState();
}

class _BarcodeScannerWithOverlayState extends State<QrCodeScreen> {
  String overlayText = "";
  bool camStarted = false;
  bool hasScanned = false;

  final MobileScannerController controller = MobileScannerController(
    formats: const [BarcodeFormat.qrCode],
    autoStart: true,
  );

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      controller.start().then((_) {
        if (mounted) {
          setState(() {
            camStarted = true;
          });
        }
      }).catchError((Object error, StackTrace stackTrace) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Something went wrong! $error'),
              backgroundColor: Colors.red,
            ),
          );
        }
      });
    });

    startCamera();

    super.initState();
  }

  void startCamera() {
    if (camStarted) {
      return;
    }
  }

  bool areAllCharactersIntegers(String input) {
    RegExp regex = RegExp(r'^[0-9]+$');

    return regex.hasMatch(input);
  }
  void onBarcodeDetect(BarcodeCapture barcodeCapture) async {
    if (barcodeCapture.barcodes.isNotEmpty &&
        barcodeCapture.barcodes.first.rawValue != null) {
      final String scannedValue = barcodeCapture.barcodes.first.rawValue!;

      controller.stop();

      setState(() {
        overlayText = scannedValue;

        bool isValid = areAllCharactersIntegers(overlayText);

        if (isValid) {
          context
              .read<AssetsRepository>()
              .searchQrs(assetQr: overlayText)
              .then(
                (values) {
              if (values.isNotEmpty) {
                AppNav.push(
                  context,
                  page: AssignedAssetDetailScreen(
                    fromScan: true,
                    assignedAsset: values[0],
                  ),
                );
              } else {
               // AppNav.push(context, page: ErrorQrScreen(valid: true));
              }
            },
          );
        } else {
         // AppNav.push(context, page: ErrorQrScreen(valid: false));
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final scanWindow = Rect.fromCenter(
      center: MediaQuery.of(context).size.center(Offset.zero),
      width: MediaQuery.of(context).size.width * 0.7,
      height: 240,
    );

    return Scaffold(

      body: Container(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Expanded(
                  child:
                  // camStarted
                  //     ?
                  Stack(
                    fit: StackFit.expand,
                    children: [
                      Center(
                        child: MobileScanner(
                          fit: BoxFit.contain,
                          onDetect: onBarcodeDetect,
                          controller: controller,
                          scanWindow: scanWindow,
                          errorBuilder: (context, error, child) {
                            return const Text('Error found');
                          },
                        ),
                      ),
                      CustomPaint(painter: ScannerOverlay(scanWindow)),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Align(
                          alignment: Alignment.bottomCenter,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              ValueListenableBuilder<TorchState>(
                                valueListenable: controller.torchState,
                                builder: (context, value, child) {
                                  final Color iconColor;

                                  switch (value) {
                                    case TorchState.off:
                                      iconColor = Colors.black;
                                      break;
                                    case TorchState.on:
                                      iconColor = Colors.yellow;
                                      break;
                                  }

                                  return IconButton(
                                    onPressed: () => controller.toggleTorch(),
                                    icon: Icon(
                                      Icons.flashlight_on,
                                      color: iconColor,
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                onPressed: () => controller.switchCamera(),
                                icon: const Icon(
                                  Icons.cameraswitch_rounded,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )),
            ],
          ),
        ),
      ),
      // floatingActionButton: camStarted
      //     ? null
      //     : FloatingActionButton(
      //         onPressed: startCamera,
      //         child: const Icon(Icons.camera_alt),
      //       ),
    );
  }
}

class ScannerOverlay extends CustomPainter {
  ScannerOverlay(this.scanWindow);

  final Rect scanWindow;
  final double borderRadius = 6.0;

  @override
  void paint(Canvas canvas, Size size) {
    final backgroundPath = Path()..addRect(Rect.largest);
    final cutoutPath = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          scanWindow,
          topLeft: Radius.circular(borderRadius),
          topRight: Radius.circular(borderRadius),
          bottomLeft: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
        ),
      );

    final backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.5)
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.dstOut;

    final backgroundWithCutout = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );

    // Create a Paint object for the white border
    final borderPaint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0; // Adjust the border width as needed

    // Calculate the border rectangle with rounded corners
// Adjust the radius as needed
    final borderRect = RRect.fromRectAndCorners(
      scanWindow,
      topLeft: Radius.circular(borderRadius),
      topRight: Radius.circular(borderRadius),
      bottomLeft: Radius.circular(borderRadius),
      bottomRight: Radius.circular(borderRadius),
    );

    // Draw the white border
    canvas.drawPath(backgroundWithCutout, backgroundPaint);
    canvas.drawRRect(borderRect, borderPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}


class AppNav {
  static Future<dynamic> push(BuildContext context, {required Widget page}) {
    return Navigator.push(context, MaterialPageRoute(builder: (_) {
      return page;
    }));
  }

  static pop(BuildContext context) {
    return Navigator.pop(context);
  }

  static Future<dynamic> pushAndRemoveUntil(BuildContext context,
      {required Widget page}) {
    return Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (_) => page), (route) => false);
  }
}
