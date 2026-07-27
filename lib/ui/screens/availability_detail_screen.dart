import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/models/availability_model.dart';


import '../../controller/survey_controller.dart';
import 'availability_images_screen.dart';
import 'edit_availability_screen.dart';

class AvailabioltyDetail extends StatefulWidget {
  AvailabioltyDetail({required this.availability, super.key});
  CloseCustomer availability;

  @override
  State<AvailabioltyDetail> createState() => _AvailabioltyDetailState();
}

class _AvailabioltyDetailState extends State<AvailabioltyDetail> {
  @override
  Widget build(BuildContext context) {
    String extractDate(String dateTimeString) {
      // Parse the date-time string
      DateTime dateTime = DateTime.parse(dateTimeString);

      // Format the date part only
      String formattedDate =
          "${dateTime.day}-${dateTime.month}-${dateTime.year}";

      return formattedDate;
    }

    final data = widget.availability;

    String auditDate = data.auditDate != null
        ? extractDate(data.auditDate.toString())
        : '';
    String createdDate = data.auditDate != null
        ? extractDate(data.auditDate.toString())
        : '';
    String updatedDate = data.auditDate != null
        ? extractDate(data.auditDate.toString())
        : '';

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
          data.customerName.toString(),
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
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Card(
                            elevation: 0,
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            color: ConstColors.white,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                iconColor: Colors.black,
                                collapsedIconColor: Colors.black,
                                title: const Text("Balance Information",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf',
                                        color: ConstColors.black)),
                                children: [

                                  myText('CustomerName:',data.customerName != null ? data.customerName.toString() : '0'),
                                  myText('SalesPersonName:',data.salesPersonName != null ? data.salesPersonName.toString() : '0'),
                                  myText('CustomerType',data.customerType != null ? data.customerType.toString() : '0'),
                                  myText('cityName:',data.cityName != null ? data.cityName.toString() : '0'),
                                  myText('AuditDate:',auditDate != null ? auditDate.toString() : '0'),
                                  myText('WhatsappNo:',data.whatsappNo != null ? data.whatsappNo.toString() : '0'),
                                  myText('CreatedDate:', createdDate != null ? createdDate.toString() : '0'),
                                  myText('UpdatedDate:',updatedDate != null ? updatedDate.toString() : '0'),
                                  myText('AuditYear:',data.auditYear != null ? data.auditYear.toString() : '0'),

                                ],
                              ),
                            )),
                        const SizedBox(height: 10),
                        Card(
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            color: ConstColors.white,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                iconColor: Colors.black,
                                collapsedIconColor: Colors.black,
                                title: const Text("Availability Audit",
                                    style: TextStyle(
                                        fontSize: 14,fontFamily: 'avenirMedium.ttf',
                                        fontWeight: FontWeight.w600,
                                        color: ConstColors.black)),
                                children: [
                                  myText(
                                      'aac_perm_close:', data.aacPermClose != null ? data.aacPermClose.toString() : 'N'),
                                  myText('aac_change_bussiness:',
                                      data.aacChagneBussiness != null ? data.aacChagneBussiness.toString() : '0'),
                                  myText('aac_sale_low:', data.aacSaleLow != null ? data.aacSaleLow.toString() : '0'),
                                  myText('aac_delay_payment:',
                                      data.aacDelayPayment != null ? data.aacDelayPayment.toString() : '0'),
                                  myText('aac_misusing_freezer:',
                                      data.aacMisusingFreezer != null ? data.aacMisusingFreezer.toString() : '0'),
                                  myText('aac_use_limited_stock:',
                                      data.aacUseLimitedStock != null ? data.aacUseLimitedStock.toString() : '0'),
                                  myText('aac_for_low_sale:',
                                      data.aacForLowSale != null ? data.aacForLowSale.toString() : '0'),
                                  myText('aac_wanted_margin:',
                                      data.aacWantedMargin != null ? data.aacWantedMargin.toString() : '0'),
                                  myText('aac_return_and_damaged:',
                                      data.aacReturnAndDamaged != null ? data.aacReturnAndDamaged.toString() : '0'),
                                  myText('aac_want_freezer_rent:',
                                      data.aacWantFreezerRent != null ? data.aacWantFreezerRent.toString() : '0'),
                                  myText('aac_Other:',data.accOther != null ? data.accOther.toString() : '0'),
                                ],
                              ),
                            )),
                        const SizedBox(height: 10),
                        Card(
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            color: ConstColors.white,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent),
                              child: ExpansionTile(

                                iconColor: Colors.black,
                                collapsedIconColor: Colors.black,
                                title: const Text("Others Information",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf',
                                        color: ConstColors.black)),
                                children: [

                                  myText('ab_k&ns:', data.abKNs != null ? data.abKNs.toString() : 'N'),
                                  myText('abf_k&ns:', data.abfKNs != null ? data.abfKNs.toString() : 'N'),
                                  myText('ab_sufi:', data.abSufi != null ? data.abSufi.toString() : 'N'),
                                  myText('abf_sufi:', data.abfSufi != null ? data.abfSufi.toString() : 'N'),
                                  myText('ab_menu:', data.abMenu != null ? data.abMenu.toString() : 'N'),
                                  myText('abf_menu:', data.abfMenu != null ? data.abfMenu.toString() : 'N'),
                                  myText('ab_big_bird:', data.abBigBird != null ? data.abBigBird.toString() : 'N'),
                                  myText('abf_big_bird:', data.abfBigBird != null ? data.abfBigBird.toString() : 'N'),
                                  myText('ab_dawn:', data.abDawn != null ? data.abDawn.toString() : 'N'),
                                  myText('abf_dawn:', data.abfDawn != null ? data.abfDawn.toString() : 'N'),
                                  myText('ab_pk_meat:', data.abPkMeat != null ? data.abPkMeat.toString() : 'N'),
                                  myText('abf_pk_meat:', data.abfPkMeat != null ? data.abfPkMeat.toString() : 'N'),
                                  myText('ab_monsawala:', data.abMonsawala != null ? data.abMonsawala.toString() : 'N'),
                                  myText(
                                      'abf_monsawala:', data.abfMonsawala != null ? data.abfMonsawala.toString() : 'N'),
                                ],
                              ),
                            )),
                        const SizedBox(height: 10),
                        Card(
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            color: ConstColors.white,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                iconColor: Colors.black,
                                collapsedIconColor: Colors.black,
                                title: const Text("Remarks",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf',
                                        color: ConstColors.black)),
                                children: [
                                  myText('Customers Remarks:',data.remarks != null ? data.remarks.toString() : 'No'),
                                  myText('Auditor Remarks:',data.auditerRemarks != null ? data.auditerRemarks.toString() : 'No'),

                                ],
                              ),
                            )),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton(

                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all<Color>(
                                      ConstColors.white),
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        //ide: BorderSide(color: Colors.red)
                                      )
                                  )
                              ),
                              // style: ElevatedButton.styleFrom(
                              //   backgroundColor: ConstColors.greenColor, // Background color
                              // ),
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) {
                                  return AImagesScreen(
                                    availabilityImages: widget.availability,
                                    availabilityReportId: data.closeId,
                                  );
                                }));
                              },
                              child: SizedBox(
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.81,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("See images", style: TextStyle(
                                        fontSize: 16,fontFamily: 'avenirMedium.ttf', color: ConstColors.black),),
                                    SizedBox(
                                      height: 40,
                                      width: 40,
                                      child: Image.asset(
                                        "assets/images/imageicon.png",
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                        ),
                        // SizedBox( height:15),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: SizedBox(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width * 0.9,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  height: 50,
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty
                                              .all<Color>(ConstColors.orange),
                                          shape: MaterialStateProperty.all<
                                              RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                                  borderRadius: BorderRadius
                                                      .circular(12),
                                                  side: BorderSide(color: Colors.white,width: 5)
                                              )
                                          )
                                      ),
                                      // style: ElevatedButton.styleFrom(
                                      //   backgroundColor: ConstColors.greenColor, // Background color
                                      // ),
                                      onPressed: () {
                                        Navigator.push(context,
                                            MaterialPageRoute(builder: (_) {
                                              return EditAvailability(
                                                availabilityData: data,
                                              );
                                            }));
                                      },
                                      child: Center(
                                        child: Text("Edit", style: TextStyle(
                                            fontSize: 16,fontWeight: FontWeight.w600, fontFamily: 'avenirMedium.ttf', color: ConstColors.black),),
                                      )),
                                ),
                            SizedBox(
                              height: 15),
                                Consumer<AvailabilityController>(
                                    builder: (context, rac, c) {
                                      return rac.isLoading
                                          ? const Center(
                                        child: SizedBox(
                                            height: 30,
                                            width: 30,
                                            child: CircularProgressIndicator()),
                                      )
                                          : SizedBox(
                                        height: 50,
                                        //  width: 120,
                                        child: ElevatedButton(
                                            style: ButtonStyle(
                                                backgroundColor: MaterialStateProperty
                                                    .all<Color>(ConstColors.orange),
                                                shape: MaterialStateProperty.all<
                                                    RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                        borderRadius: BorderRadius
                                                            .circular(12),
                                                        side: BorderSide(color: Colors.white,width: 5)
                                                    )
                                                )
                                            ),
                                            onPressed: () {
                                              rac.deleteAvailabilityData(
                                                  context, widget.availability.closeId);
                                              rac.deleteAvailabilityImagesData(
                                                  context, widget.availability.closeId);
                                            },
                                            child: Center(
                                              child: Text("Delete", style: TextStyle(
                                                  fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: ConstColors
                                                  .black),),
                                            )
                                        ),
                                      );
                                    }),


                              ],
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              );

          }
      ),
      // floatingActionButton: buildFloatingActionButton(),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget myText(String title, String description) {
    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: Colors.black),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.39,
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