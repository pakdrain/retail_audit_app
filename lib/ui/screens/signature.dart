import 'dart:convert'; // For base64 encoding
import 'dart:typed_data'; // For Uint8List
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:signature/signature.dart';
import 'package:http/http.dart' as http;

class SignaturePage extends StatefulWidget {
  const SignaturePage({super.key});

  @override
  _SignaturePageState createState() => _SignaturePageState();
}

class _SignaturePageState extends State<SignaturePage> {
  late SignatureController _controller;
  late TextEditingController _base64Controller; // Controller for TextField

  Color _penColor = Colors.black;
  double _penStrokeWidth = 5.0;

  @override
  void initState() {
    super.initState();
    _controller = SignatureController(
      penStrokeWidth: _penStrokeWidth,
      penColor: _penColor,
    );
    _base64Controller = TextEditingController(); // Initialize the controller
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(50),
          ),
          width: 900,
          height: 200,
          child: Stack(
            children: [
              Signature(
                controller: _controller,
                backgroundColor: Colors.white,
              ),
              Positioned(
                top: 10,
                right: 10,
                child: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.black),
                  onPressed: () {
                    _controller.clear();
                    _base64Controller.clear(); // Clear Base64 TextField
                  },
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 5),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // ElevatedButton(
            //   onPressed: () {
            //     _controller.clear();
            //     _base64Controller.clear(); // Clear Base64 TextField
            //   },
            //   child: const Text('Clear Signature'),
            // ),
            ElevatedButton(
              onPressed: () async {
                if (_controller.isNotEmpty) {
                  var data = await _controller.toPngBytes();
                  if (data != null) {
                    // Convert image data to Base64
                    String base64String = base64Encode(data);

                    // Print Base64 string to terminal
                    print('Base64 String: $base64String');

                    _base64Controller.text = base64String;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Signature saved as image')),
                    );
                  }
                }
              },
              child: const Text('Save Signature'),
            ),
          ],
        ),
      ],
    );
  }

  void _showColorPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Pick a color'),
          content: SingleChildScrollView(
            child: BlockPicker(
              pickerColor: _penColor,
              onColorChanged: (Color color) {
                setState(() {
                  _penColor = color;
                  //  _controller.penColor = _penColor; // Update controller directly
                });
              },
            ),
          ),
          actions: <Widget>[
            ElevatedButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  void _showStrokeWidthPicker(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Pick stroke width'),
          content: Slider(
            min: 1.0,
            max: 10.0,
            divisions: 10,
            value: _penStrokeWidth,
            onChanged: (double value) {
              setState(() {
                _penStrokeWidth = value;
                //    _controller.penStrokeWidth = _penStrokeWidth; // Update controller directly
              });
            },
          ),
          actions: <Widget>[
            ElevatedButton(
              child: const Text('Close'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    _base64Controller.dispose(); // Dispose of the TextEditingController
    super.dispose();
  }
}
