import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

import '../../report/pages/report.dart';

class StockTakeImages extends StatefulWidget {
  final int stockId;
  const StockTakeImages({super.key, required this.stockId});

  @override
  State<StockTakeImages> createState() => _StockTakeImagesState();
}

class _StockTakeImagesState extends State<StockTakeImages> {
  final ImagePicker _picker = ImagePicker();
  List<File> _selectedImages = [];
  bool isLoading = false;

  /// Toggle debug mode
  bool debugMode = true; // ✅ set to false for real upload

  Future<String> _fileToBase64(File file) async {
    final bytes = await file.readAsBytes();
    return base64Encode(bytes);
  }

  /// Pick Image (camera/gallery/multiple)
  Future<void> _pickImage() async {
    if (_selectedImages.length >= 9) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You can select a maximum of 9 images")),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Capture from Camera"),
                onTap: () async {
                  Navigator.pop(context);
                  final picked = await _picker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 70,
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedImages.add(File(picked.path));
                    });
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text("Select Single from Gallery"),
                onTap: () async {
                  Navigator.pop(context);
                  final picked = await _picker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 70,
                  );
                  if (picked != null) {
                    setState(() {
                      _selectedImages.add(File(picked.path));
                    });
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.collections),
                title: const Text("Select Multiple from Gallery"),
                onTap: () async {
                  Navigator.pop(context);
                  final pickedList = await _picker.pickMultiImage(
                    imageQuality: 70,
                  );
                  if (pickedList.isNotEmpty) {
                    final remain = 9 - _selectedImages.length;
                    final limited = pickedList.take(remain).toList();
                    setState(() {
                      _selectedImages
                          .addAll(limited.map((e) => File(e.path)));
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }
// Other code remains the same...

  Future<void> _submitImages() async {
    if (_selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please select at least one image.")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      List<String> base64Images = await Future.wait(
        _selectedImages.map((file) => _fileToBase64(file)),
      );

      Map<String, dynamic> payload = {
        "stock_id": widget.stockId,
      };

      for (int i = 0; i < base64Images.length; i++) {
        payload["image${i + 1}"] = base64Images[i];
      }

      for (int i = base64Images.length; i < 9; i++) {
        payload["image${i + 1}"] = null;
      }

      final response = await http.post(
        Uri.parse("http://119.63.139.121:8081/ords/sabroso_ords/audit/stock-take-images"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(payload),
      );
      if (debugMode) {
        print("✅ Payload: ${jsonEncode(payload)}");
        print("✅ Response: ${response.body}");
      }

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Images uploaded successfully!")),
        );

        // ✅ Add this line to navigate to the ReportScreen
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => Reportform()), 
        );

      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Upload failed: ${response.statusCode}")),
        );
      }
    } catch (e) {
      if (debugMode) {
        print("❌ Error: $e");
      }
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.all(10),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: _selectedImages.length + 1,
          itemBuilder: (context, index) {
            if (index == _selectedImages.length) {
              return GestureDetector(
                onTap: _pickImage,
                child: Container(
                  color: Colors.grey[300],
                  child: const Icon(Icons.add_a_photo, size: 40),
                ),
              );
            }
            return Stack(
              children: [
                Positioned.fill(
                  child: Image.file(
                    _selectedImages[index],
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedImages.removeAt(index);
                      });
                    },
                    child: Container(
                      decoration: const BoxDecoration(
                        color: Colors.black54,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.close,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: isLoading ? null : _submitImages,
            icon: isLoading
                ? const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    color: Colors.white, strokeWidth: 2))
                : const Icon(Icons.upload),
            label: Text(
                isLoading ? "Processing..." : (debugMode ? "Submit (Debug)" : "Submit Images")),
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
            ),
          ),
        )
      ],
    );
  }
}