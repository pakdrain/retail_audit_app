import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/DbmsControllers.dart';

import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/models/images_model.dart';

import '../../models/dbmsdata.dart';
import '../../models/survey_models.dart';

// ignore: must_be_immutable
class ImagesDbmsScreen extends StatefulWidget {
  ImagesDbmsScreen(
      {required this.surveyReportId, required this.surveyData, Key? key})
      : super(key: key);
  String? surveyReportId;
  dbms_Data surveyData;
  @override
  State<ImagesDbmsScreen> createState() => _ImagesScreenState();
}

class _ImagesScreenState extends State<ImagesDbmsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {

      Provider.of<DbmsController>(context, listen: false).getImagesData(imageid: widget.surveyReportId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          toolbarHeight: 40,
          leading: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(Icons.arrow_back_ios_new_outlined, size: 15)),
          automaticallyImplyLeading: false,
          backgroundColor: ConstColors.greenColor,
          elevation: 0.0,
          iconTheme: const IconThemeData(color: Colors.white),
          title: Text(
            widget.surveyData.customerName.toString(),
            style: const TextStyle(
                color: Colors.white,
                fontFamily: 'avenirMedium.ttf',
                fontSize: 16),
          ),
        ),
        body: LayoutBuilder(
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
                child: SingleChildScrollView(
                  child: FutureBuilder<Imagesdata>(
                      future:
                      Provider.of<DbmsController>(context, listen: false)
                          .getImagesData(imageid: widget.surveyReportId),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            // child: Text("Images not found!"),
                            child: CircularProgressIndicator(),
                          );
                        } else if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        } else {
                          final imagesData = snapshot.data!;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              imagesRow(
                                title: 'front side pic',
                                data: imagesData.frontSidePic,
                              ),
                              imagesRow(
                                title: 'Freezer Outside',
                                data: imagesData.freezerOutPic,
                              ),
                              imagesRow(
                                title: 'Freezer Inside',
                                data: imagesData.freezerInsidePic,
                              ),
                              imagesRow(
                                title: 'Price List',
                                data: imagesData.priceListPic,
                              ),
                              imagesRow(
                                title: 'Barcode',
                                data: imagesData.barcodePic,
                              ),
                              imagesRow(
                                title: 'Extra 1',
                                data: imagesData.optional1,
                              ),
                              imagesRow(
                                title: 'Extra 2',
                                data: imagesData.optional2,
                              ),
                              imagesRow(
                                title: 'Extra 3',
                                data: imagesData.optional3,
                              ),
                              imagesRow(
                                title: 'Extra 4',
                                data: imagesData.optional4,
                              ),
                              imagesRow(
                                title: 'Extra 5',
                                data: imagesData.optional5,
                              ),
                              imagesRow(
                                title: 'Extra 6',
                                data: imagesData.optional6,
                              ),
                              imagesRow(
                                title: 'Extra 7',
                                data: imagesData.optional7,
                              ),
                              imagesRow(
                                title: 'Customer Signature',
                                data: imagesData.Signature,
                              ),
                            ],
                          );
                        }
                      }),
                ),
              );
            }));
  }

  Widget imagesRow({required String title, String? data}) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
            'Image does not exist',
            style: TextStyle(
                color: Colors.white,
                fontFamily: 'avenirMedium.ttf',
                fontSize: 14),
          ),
          const SizedBox(height: 6),
          const Divider(
            color: ConstColors.white,
            thickness: 2,
          )
        ],
      ),
    );
  }
}
