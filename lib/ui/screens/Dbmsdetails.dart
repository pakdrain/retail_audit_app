import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/DbmsControllers.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/ui/screens/EditDbmsreport.dart';
import 'package:retail_audit_app/ui/screens/survey_images_screen.dart';

import '../../controller/survey_controller.dart';
import '../../models/dbmsdata.dart';
import '../../services/formater.dart';
import 'ImagesDbmsScreens.dart';
import 'editaddsyrey_screen.dart';

// ignore: must_be_immutable
class DBMSDetailScreen extends StatefulWidget {
  DBMSDetailScreen({required this.surveyData, super.key});
  dbms_Data surveyData;

  @override
  State<DBMSDetailScreen> createState() => _DBMSDetailScreenState();
}

class _DBMSDetailScreenState extends State<DBMSDetailScreen> {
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

    final data = widget.surveyData;

    String lastInvoiceDate = data.lastInvoiceDate != null
        ? extractDate(data.lastInvoiceDate.toString())
        : '0';
    String lastReceivedDate = data.lastRecievedDate != null
        ? extractDate(data.lastRecievedDate.toString())
        : '0';
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(
              Icons.arrow_back_ios_new_outlined,
              size: 15,
            )),
        automaticallyImplyLeading: false,
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          data.customerName.toString(),
          style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontFamily: 'avenirMedium.ttf'),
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
                            data: Theme.of(context)
                                .copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              iconColor: ConstColors.black,
                              collapsedIconColor: ConstColors.black,
                              title: const Text("Balance Information",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'avenirMedium.ttf',
                                      fontWeight: FontWeight.w600,
                                      color: ConstColors.black)),
                              children: [
                                myText('Outstanding Amount:',
                                    ValueFormatter.formatPrice(num.tryParse(data.customerBalance.toString()) ?? 0)),
                                myText(
                                    'Confirmed Balance:',
                                    data.confirmedBalance != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.confirmedBalance.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'MR Amount:',
                                    data.amount != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.amount.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'SRA Amount:',
                                    data.damagedStock != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.damagedStock.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'Tax Challan Amount:',
                                    data.taxChallan != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.taxChallan.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'Unreconciled Amount:',
                                    data.difference != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.difference.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'Last invoice Date:', lastInvoiceDate ?? '0'),
                                myText(
                                    'Last invoice Amount:',
                                    data.lastInvoiceAmount != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.lastInvoiceAmount.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'Last Received Date:', lastReceivedDate ?? '0'),
                                myText(
                                    'Last Received Amount:',
                                    data.lastRecievedAmount != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.lastRecievedAmount.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'Tax Challan Month:',
                                    data.taxChallanMonth != null
                                        ? data.taxChallanMonth.toString()
                                        : '0'),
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
                            data: Theme.of(context)
                                .copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              iconColor: ConstColors.black,
                              collapsedIconColor: ConstColors.black,
                              title: const Text("Freezer Information",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'avenirMedium.ttf',
                                      fontWeight: FontWeight.w600,
                                      color: ConstColors.black)),
                              children: [
                                myText(
                                    'Freezer Qty in ERP (Sabroso):',
                                    data.freezerQty != null
                                        ? data.freezerQty.toString()
                                        : '0'),
                                myText(
                                    'Physical Freezer Qty (Sabroso):',
                                    data.freezersPresent != null
                                        ? data.freezersPresent.toString()
                                        : '0'),
                                myText(
                                    'Customer Owned Freezer:',
                                    data.custOwnFreezer != null
                                        ? data.custOwnFreezer.toString()
                                        : '0'),
                                myText('Freezer Rent:',
                                    data.rent != null ? ValueFormatter.formatPrice(num.tryParse(data.rent.toString()) ?? 0) : '0'),
                                myText(
                                    'Price List:',
                                    data.priceListUpdated != null
                                        ? data.priceListUpdated.toString()
                                        : '0'),
                                myText(
                                    'Freezer Condition:',
                                    data.freezerCondition != null
                                        ? data.freezerCondition.toString()
                                        : '0'),
                                myText(
                                    'Product Stacking:',
                                    data.properyStacked != null
                                        ? data.properyStacked.toString()
                                        : '0'),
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
                            data: Theme.of(context)
                                .copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              iconColor: ConstColors.black,
                              collapsedIconColor: ConstColors.black,
                              title: const Text("Others Information",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'avenirMedium.ttf',
                                      fontWeight: FontWeight.w600,
                                      color: ConstColors.black)),
                              children: [
                                myText(
                                    'Old SO Balance:',
                                    data.oldSoAmount != null
                                        ? ValueFormatter.formatPrice(num.tryParse(data.oldSoAmount.toString()) ?? 0)
                                        : '0'),
                                myText(
                                    'Old SO Name:',
                                    data.oldSo != null
                                        ? data.oldSo.toString()
                                        : '0'),
                                myText(
                                    'Customer Status:',
                                    data.customerStatus != null
                                        ? data.customerStatus.toString()
                                        : '0'),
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
                            data: Theme.of(context)
                                .copyWith(dividerColor: Colors.transparent),
                            child: ExpansionTile(
                              iconColor: ConstColors.black,
                              collapsedIconColor: ConstColors.black,
                              title: const Text("Remarks",
                                  style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'avenirMedium.ttf',
                                      fontWeight: FontWeight.w600,
                                      color: ConstColors.black)),
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    children: [
                                      const Text(
                                        "Auditor Remarks:",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'avenirMedium.ttf',
                                            fontWeight: FontWeight.w600,
                                            color: ConstColors.black),
                                      ),
                                      Text(
                                          data.auditorRemarks != null
                                              ? data.auditorRemarks.toString()
                                              : 'NO',
                                          textAlign: TextAlign.justify,
                                          style: const TextStyle(
                                              fontSize: 18,
                                              fontFamily: 'avenirMedium.ttf',
                                              fontWeight: FontWeight.w600,
                                              color: ConstColors.greyColor)),
                                      const Divider(
                                        color: ConstColors.black,
                                      ),
                                      const Text(
                                        "Customers Remarks:",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'avenirMedium.ttf',
                                            fontWeight: FontWeight.w600,
                                            color: ConstColors.black),
                                      ),
                                      Text(
                                          data.remarks != null
                                              ? data.remarks.toString()
                                              : 'NO',
                                          textAlign: TextAlign.justify,
                                          style: const TextStyle(
                                              fontSize: 16,
                                              fontFamily: 'avenirMedium.ttf',
                                              fontWeight: FontWeight.w600,
                                              color: ConstColors.greyColor)),
                                      const Divider(
                                        color: ConstColors.black,
                                      ),
                                      const Text(
                                        "Sales team remarks:",
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'avenirMedium.ttf',
                                            fontWeight: FontWeight.w600,
                                            color: ConstColors.black),
                                      ),
                                      Text(
                                          data.salesTeamRemark != null
                                              ? data.salesTeamRemark.toString()
                                              : 'NO',
                                          textAlign: TextAlign.justify,
                                          style: const TextStyle(
                                              fontSize: 14,
                                              fontFamily: 'avenirMedium.ttf',
                                              fontWeight: FontWeight.w600,
                                              color: ConstColors.greyColor)),
                                    ],
                                  ),
                                )

                                // myText('Auditor Remarks:',data.auditorRemarks != null ? data.auditorRemarks.toString() : '0'),
                                // myText('Customers Remarks:',data.remarks != null ? data.remarks.toString() : '0'),
                                // myText(
                                //     'Sales team remarks:',data.salesTeamRemark != null ? data.salesTeamRemark.toString() : '0'),
                              ],
                            ),
                          )),
                      const SizedBox(height: 10),
                      SizedBox(
                        height: 50,
                        child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStatePropertyAll<Color>(
                                    ConstColors.white),
                                shape:
                                MaterialStatePropertyAll<RoundedRectangleBorder>(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      //ide: BorderSide(color: Colors.red)
                                    ))),
                            onPressed: () {
                              print("retail id dbms${widget.surveyData.retailId.toString()}");
                              Navigator.push(context,
                                  MaterialPageRoute(builder: (_) {
                                    return ImagesDbmsScreen(
                                      surveyReportId:
                                      widget.surveyData.retailId.toString(),
                                      surveyData: data,
                                    );
                                  }));
                            },
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width * 0.81,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    "See images",
                                    style: TextStyle(
                                        fontFamily: 'avenirMedium.ttf',
                                        fontSize: 16,
                                        color: ConstColors.black,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  SizedBox(
                                    height: 40,
                                    width: 40,
                                    child: Image.asset(
                                      // "assets/images/Reel.png"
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
                          width: MediaQuery.of(context).size.width * 0.9,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height: 50,
                                child: ElevatedButton(
                                    style: ButtonStyle(
                                        backgroundColor:
                                        MaterialStatePropertyAll<Color>(
                                            ConstColors.orange),
                                        shape: MaterialStatePropertyAll<
                                            RoundedRectangleBorder>(
                                            RoundedRectangleBorder(
                                                borderRadius:
                                                BorderRadius.circular(12),
                                                side: const BorderSide(
                                                    color: Colors.white,
                                                    width: 5)))),
                                    onPressed: () {
                                      Navigator.push(context,
                                          MaterialPageRoute(builder: (_) {
                                            return EditDBMSReport(
                                              surveyData: data,
                                            );
                                          }));
                                    },
                                    child: const Center(
                                      child: Text(
                                        "Edit",
                                        style: TextStyle(
                                            fontFamily: 'avenirMedium.ttf',
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: ConstColors.black),
                                      ),
                                    )),
                              ),
                              const SizedBox(height: 15),
                              Consumer<DbmsController>(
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
                                      child: ElevatedButton(
                                          style: ButtonStyle(
                                              backgroundColor:
                                              MaterialStatePropertyAll<Color>(
                                                  ConstColors.orange),
                                              shape: MaterialStatePropertyAll<
                                                  RoundedRectangleBorder>(
                                                  RoundedRectangleBorder(
                                                      borderRadius:
                                                      BorderRadius.circular(
                                                          12),
                                                      side: const BorderSide(
                                                          color: Colors.white,
                                                          width: 5)))),
                                          onPressed: () {
                                            rac.deletedbmsData(
                                                context,
                                                widget.surveyData.retailId
                                                    .toString());
                                          },
                                          child: const Center(
                                            child: Text(
                                              "Delete",
                                              style: TextStyle(
                                                  fontFamily: 'avenirMedium.ttf',
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.w600,
                                                  color: ConstColors.black),
                                            ),
                                          )),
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
          }),
      // floatingActionButton: buildFloatingActionButton(),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget myText(
      String title,
      String description,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 14,
                fontFamily: 'avenirMedium.ttf',
                fontWeight: FontWeight.w600,
                color: ConstColors.black),
          ),
          Text(
            description,
            textAlign: TextAlign.justify,
            style: const TextStyle(
                fontSize: 14,
                fontFamily: 'avenirMedium.ttf',
                fontWeight: FontWeight.w600,
                color: ConstColors.greyColor),
          ),
        ],
      ),
    );
  }
}
