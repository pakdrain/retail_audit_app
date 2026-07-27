// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'package:retail_audit/constants/constants.dart';
// import 'package:retail_audit/controller/availabilty_controller.dart';
//
// import 'package:retail_audit/controller/survey_controller.dart';
// import 'package:retail_audit/models/availability_model.dart';
// import 'package:retail_audit/models/images_model.dart';
//
// class AImagesScreen extends StatefulWidget {
//   AImagesScreen({required this.Aimages, Key? key}) : super(key: key);
//   CloseCustomer Aimages;
//
//   @override
//   State<AImagesScreen> createState() => _AImagesScreenState();
// }
//
// class _AImagesScreenState extends State<AImagesScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
//       final provider =
//       Provider.of<RetailAuditController>(context, listen: false);
//       //provider.getImagesData(reatilId: widget.surveyReportId);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final images = widget.Aimages;
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: ConstColors.darkblueColor,
//         elevation: 0.0,
//         iconTheme: const IconThemeData(color: Colors.white),
//         title: Text(
//           widget.Aimages.customerName.toString(),
//             style: TextStyle( color: ConstColors.white, fontSize: 20, fontWeight: FontWeight.w700),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child:  Column(
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     imagesRow(
//                       title: 'image1',
//                       data: images.image1,
//                     ),
//                     imagesRow(
//                       title: 'image2',
//                       data: images.image2,
//                     ),
//                     imagesRow(
//                       title: 'image3',
//                       data: images.image3,
//                     ),
//                     imagesRow(
//                       title: 'image4',
//                       data: images.image3,
//                     ),
//                     imagesRow(
//                       title: 'image5',
//                       data: images.image5,
//                     ),
//                     imagesRow(
//                       title: 'image6',
//                       data: images.image6,
//                     ),
//
//                   ],
//                 ),
//
//       ),
//     );
//   }
//
//   Widget imagesRow({required String title, String? data}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Text(
//               title,
//               style: const TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w600,
//                 color: Colors.black,
//               ),
//             ),
//           ),
//           data != null
//               ? Image.memory(
//             base64.decode(data),
//             width: double.maxFinite,
//             fit: BoxFit.fitHeight,
//           )
//               : const Text('Image not exists'),
//           const SizedBox(height: 6),
//           const Divider(
//             color: ConstColors.greyColor,
//           )
//         ],
//       ),
//     );
//   }
// }




import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';

import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/models/images_model.dart';

import '../../models/availability_model.dart';
import '../../models/survey_models.dart';

class AImagesScreen extends StatefulWidget {
  AImagesScreen({required this.availabilityReportId,required this.availabilityImages, Key? key}) : super(key: key);
  int? availabilityReportId;
  CloseCustomer availabilityImages;
  @override
  State<AImagesScreen> createState() => _AImagesScreenState();
}

class _AImagesScreenState extends State<AImagesScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      final provider =
      Provider.of<AvailabilityController>(context, listen: false);
      provider.getAvailabilityImages(closeId: widget.availabilityReportId);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new_outlined ,size: 15,)),
        automaticallyImplyLeading: false,
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          widget.availabilityImages.customerName.toString(),
          style: const TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf',fontSize: 16),
        ),
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return
              Container(
                height: constraints.maxHeight,
                width: constraints.maxWidth,
                decoration: BoxDecoration(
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
                  child: FutureBuilder<AvailabilityImages>(
                      future: Provider.of<AvailabilityController>(
                          context, listen: false)
                          .getAvailabilityImages(
                          closeId: widget.availabilityReportId),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return const Center(
                            // child: Text("Images not found!"),
                            child: CircularProgressIndicator(),
                          );
                        } else
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(
                            child: CircularProgressIndicator(),
                          );
                        } else {
                          final imagesData = snapshot.data!;
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              imagesRow(
                                title: 'Image_1',
                                data: imagesData.image1,
                              ),
                              imagesRow(
                                title: 'Image_2',
                                data: imagesData.image2,
                              ),
                              imagesRow(
                                title: 'Image_3',
                                data: imagesData.image3,
                              ),
                              imagesRow(
                                title: 'Image_4',
                                data: imagesData.image4,
                              ),
                              imagesRow(
                                title: 'Image_5',
                                data: imagesData.image5,
                              ),
                              imagesRow(
                                title: 'Image_6',
                                data: imagesData.image6,
                              ),
                            ],
                          );
                        }
                      }),
                ),
              );
          }
      ),
    );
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
                  fontSize: 16,
                  fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf',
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
                : const Text('Image does not exist',style: TextStyle(color: ConstColors.white,fontFamily: 'avenirMedium.ttf',fontSize: 14),),
            const SizedBox(height: 6),
            const Divider(
              color: ConstColors.white,thickness: 2,
            )
          ],
        ),
        );
    }
}