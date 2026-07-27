import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
class CompressImage {

  Future<File?> compressImage(String selectedImgPath) async {
    final file = File(selectedImgPath);

    // Check if the file size is less than or equal to 1 MB
    final fileSizeInBytes = file.lengthSync();

    final fileSizeInMB = fileSizeInBytes / (1024 * 1024);

    if (fileSizeInMB <= 1) {
      debugPrint('Image size is already 1 MB or less. Skipping compression.');
      return file; // Return the original file without compression
    }
    // Compress the image
    final result = await FlutterImageCompress.compressWithFile(
      selectedImgPath,
      minWidth: 1024,
      minHeight: 1024,
      quality:
      30, // Adjust quality as needed, higher values result in better quality
    );

    if (result == null) {
      debugPrint('Failed to compress the image.');
      return null;
    }

    // Create a new file with the compressed data
    final extension = selectedImgPath.split('.').last;
    final compressedFile = File(
      selectedImgPath.replaceAll('.$extension', '_compressed.$extension'),
    );

    await compressedFile.writeAsBytes(result);

    // Log the compressed image size
    final newKb = compressedFile.lengthSync() / 1024;
    final newMb = newKb / 1024;
    debugPrint('Compressed image size: $newMb MB');

    return compressedFile;
  }
  Future<File?> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      return File(pickedFile.path);
    }

    return null;
  }
  // Future<File?> compressImage(String selectedImgPath) async {
  //   final file = File(selectedImgPath);
  //
  //   // Check if the file size is less than or equal to 1 MB
  //   final fileSizeInBytes = file.lengthSync();
  //   final fileSizeInMB = fileSizeInBytes / (1024 * 1024);
  //
  //   if (fileSizeInMB <= 1) {
  //     debugPrint('Image size is already 1 MB or less. Skipping compression.');
  //     return file; // Return the original file without compression
  //   }
  //
  //   // Calculate the target quality based on the desired compressed size
  //   double targetQuality = 1.0; // Initial quality value
  //   final targetSizeInMB = 1.0; // Target compressed size in MB
  //
  //   double newMb; // Declare newMb outside the loop
  //   late File compressedFile; // Declare compressedFile outside the loop
  //
  //   do {
  //     targetQuality -= 0.1; // Decrease quality by 0.1 each iteration
  //
  //     // Compress the image with the updated quality
  //     final result = await FlutterImageCompress.compressWithFile(
  //       selectedImgPath,
  //       minWidth: 1024,
  //       minHeight: 1024,
  //       quality: (targetQuality * 100).toInt(),
  //     );
  //
  //     if (result == null) {
  //       debugPrint('Failed to compress the image.');
  //       return null;
  //     }
  //
  //     // Create a new file with the compressed data
  //     final extension = selectedImgPath.split('.').last;
  //     compressedFile = File(
  //       selectedImgPath.replaceAll('.$extension', '_compressed.$extension'),
  //     );
  //
  //     await compressedFile.writeAsBytes(result);
  //
  //     // Log the compressed image size
  //     final newKb = compressedFile.lengthSync() / 1024;
  //     newMb = newKb / 1024;
  //     debugPrint('Compressed image size: $newMb MB');
  //
  //     // Check if the compressed size is within the target size
  //   } while (newMb > targetSizeInMB);
  //
  //   return compressedFile;
  // }



}
