import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/models/survey_models.dart';

class ImageGridScreen extends StatefulWidget {
  final String? retailId;
  final SurveyData? surveyData;

  const ImageGridScreen({Key? key, this.retailId, this.surveyData})
      : super(key: key);

  @override
  _ImageGridScreenState createState() => _ImageGridScreenState();
}

class _ImageGridScreenState extends State<ImageGridScreen> {
  List<Map<String, dynamic>>? imageList; // Nullable list
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchImages(); // Fetch images when the screen loads
  }

  Future<void> _fetchImages() async {
    try {
      final imagesData =
          await Provider.of<RetailAuditController>(context, listen: false)
              .getImagesData(reatilId: widget.surveyData?.retailId);

      setState(() {
        imageList = [
          {'title': 'Front Side pic', 'data': imagesData.frontSidePic},
          {'title': 'Freezer Outside', 'data': imagesData.freezerOutPic},
          {'title': 'Freezer Inside', 'data': imagesData.freezerInsidePic},
          {'title': 'Price List', 'data': imagesData.priceListPic},
          {'title': 'Barcode', 'data': imagesData.barcodePic},
          {'title': 'Extra 1', 'data': imagesData.optional1},
          {'title': 'Extra 2', 'data': imagesData.optional2},
          {'title': 'Extra 3', 'data': imagesData.optional3},
          {'title': 'Extra 4', 'data': imagesData.optional4},
          {'title': 'Extra 5', 'data': imagesData.optional5},
          {'title': 'Extra 6', 'data': imagesData.optional6},
          {'title': 'Extra 7', 'data': imagesData.optional7},
        ];
        isLoading = false; // Stop loading when data is fetched
      });
    } catch (e) {
      print('Error fetching images: $e');
      setState(() {
        isLoading = false;
      });
    }
  }

  void _deleteImage(int index) {
    setState(() {
      imageList?[index]['data'] = null; // Set the image data to null locally
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 800,
      child: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Container(
            height: constraints.maxHeight,
            width: constraints.maxWidth,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                tileMode: TileMode.mirror,
                colors: [
                  ConstColors.greenColor,
                  ConstColors.blueColor,
                ],
              ),
            ),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3, // Number of columns
                crossAxisSpacing: 4.0,
                mainAxisSpacing: 4.0,
                childAspectRatio: 0.5, // Adjust for image aspect ratio
              ),
              itemCount: imageList?.length,
              itemBuilder: (context, index) {
                final image = imageList?[index];
                final String? imageData = image?['data'];

                return Container(
                  color: Colors.red,
                  child: Column(
                    children: [
                      imagesRow(
                        title: image?['title'] as String,
                        data: imageData,
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          if (imageData == null)
                            IconButton(
                              icon: const Icon(Icons.add_a_photo,
                                  color: Colors.white),
                              onPressed: () {
                                // Handle adding new image logic here
                              },
                            )
                          else
                            IconButton(
                              icon:
                                  const Icon(Icons.delete, color: Colors.white),
                              onPressed: () =>
                                  _deleteImage(index), // Delete locally
                            ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget imagesRow({required String title, String? data}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        //  mainAxisAlignment: MainAxisAlignment.,
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                fontFamily: 'avenirMedium.ttf',
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          data != null
              ? Image.memory(
                  base64.decode(data),
                  width: double.maxFinite,
                  fit: BoxFit.fitHeight,
                )
              : const Text(
                  'Image not exists',
                  style: TextStyle(
                      color: Colors.white,
                      fontFamily: 'avenirMedium.ttf',
                      fontSize: 14),
                ),
        ],
      ),
    );
  }
}
