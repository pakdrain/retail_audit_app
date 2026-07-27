import 'package:flutter/material.dart';

import '../../constants/constants.dart';
import '../../models/availability_model.dart';
import '../../models/dbmsdata.dart';
import 'Dbmsdetails.dart';
import 'EditDbmsreport.dart';
import 'availability_detail_screen.dart';
import 'edit_availability_screen.dart';
class FilteredResultScreenDbms extends StatefulWidget {
  FilteredResultScreenDbms({
    this.avalablitylist,
    this.surveryDataList,
    super.key});

  List<CloseCustomer> ? avalablitylist;
  List<dbms_Data> ? surveryDataList;

  @override
  State<FilteredResultScreenDbms> createState() => _FilteredResultScreenDbmsState();
}

class _FilteredResultScreenDbmsState extends State<FilteredResultScreenDbms> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 40,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new_outlined,size: 15,)),
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        title: Text(
          // ignore: unnecessary_null_comparison
            widget.avalablitylist != null ? "Availability Report":  "Survey Report",
            style: TextStyle(color:ConstColors.white,fontFamily: 'avenirMedium.ttf',fontSize: 16 )
        ),
      ),
      body:LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Container(
              height: double.maxFinite,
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
              child: ListView.builder(
                  itemCount: widget.avalablitylist?.length ??
                      widget.surveryDataList?.length,
                  itemBuilder: (context, index) {
                    final surveyData = widget.surveryDataList?[index];
                    final closeCustomer = widget.avalablitylist?[index];
                    return GestureDetector(
                      onTap: () {
                        if (closeCustomer != null) {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) {
                                return AvailabioltyDetail(
                                  availability: closeCustomer,
                                );
                              }));
                        } else {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (_) {
                                return DBMSDetailScreen(surveyData: surveyData!,
                                );
                              }));
                        }
                      },
                      child: Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0),
                        ),
                        color: ConstColors.white,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 8, bottom: 8),
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(right: 0, left: 16),
                                child: Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [

                                      SizedBox(
                                        width: MediaQuery
                                            .of(context)
                                            .size
                                            .width * 0.7,
                                        child: Text(
                                          closeCustomer?.customerName ??
                                              surveyData?.customerName ?? '',
                                          maxLines: 3,
                                          textAlign: TextAlign.start,
                                          style: const TextStyle(
                                              fontSize: 14,fontFamily: 'avenirMedium.ttf',
                                              fontWeight: FontWeight.w600,
                                              color: Colors.black),
                                        ),
                                      ),
                                      IconButton(
                                        padding: const EdgeInsets.all(4),
                                        onPressed: () {
                                          if (closeCustomer != null) {
                                            Navigator.push(context,
                                                MaterialPageRoute(builder: (_) {
                                                  return EditAvailability(
                                                    availabilityData: closeCustomer,
                                                  );
                                                }));
                                          } else {
                                            Navigator.push(context,
                                                MaterialPageRoute(builder: (_) {
                                                  return EditDBMSReport(
                                                    surveyData: surveyData,
                                                  );
                                                }));
                                          }
                                        },
                                        icon: Image.asset(
                                          "assets/images/edit.png",
                                          // color: Colors.white,
                                          width: 20, // Set the desired width
                                          height: 20, // Set the desired height
                                        ),
                                      ),
                                    ]
                                ),
                              ),
                              myText(
                                "SalePersons:",
                                closeCustomer?.salesPersonName ??
                                    surveyData?.salesPersonName ?? '',
                              ),
                              myText(
                                "CustomerType:",
                                closeCustomer?.customerType ??
                                    surveyData?.customerType ?? '',
                              ),
                              myText(
                                surveyData != null ? "Audit Year" : "City:",
                                "${closeCustomer?.cityName ??
                                    surveyData?.auditYear ?? ''}",
                              ),
                              // myText(
                              //   "Audit Date:",
                              //   availalabilatyData.createdDate != null
                              //       ? DateFormat('yyyy-MM-dd').format(
                              //       DateTime.parse(
                              //           availalabilatyData.createdDate!))
                              //       : '',
                              // ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
            );
          }
      ),
    );
  }
  Widget myText(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600, fontFamily: 'avenirMedium.ttf',color: Colors.black),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.5,
            child: Text(
              description,
              maxLines: 3,
              textAlign: TextAlign.end,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: ConstColors.greyColor),
            ),
          ),
        ],
      ),
    );
  }

}