import 'package:flutter/material.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import '../../controller/auditor_controller.dart';
import '../../models/Auditor_model.dart';

class Filtersurvey extends StatefulWidget {
  Filtersurvey({
    this.cutomer,
    this.sales_persons,
    super.key});
  List<Survey_customer> ? cutomer;
  List<Survey_salesPerson> ? sales_persons;
  @override
  State<Filtersurvey> createState() => _FiltersurveyState();
}

class _FiltersurveyState extends State<Filtersurvey> {
  @override
  void initState() {
    Provider.of<AuditorController>(context, listen: false)
        .getAuditorSurSP();
    Provider.of<AuditorController>(context, listen: false)
        .getAuditorSurCustomer();

    super.initState();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);

  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 40,
        leading: IconButton(onPressed: () {
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new_outlined, size: 15,)),
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        title: Text(
          widget.sales_persons != null ? "Survey SalesPerson" : "Survey Customer",
          style: TextStyle(color: Colors.white,
              fontFamily: 'avenirMedium.ttf',
              fontSize: 16),
        ),
      ),
      body: LayoutBuilder(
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
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ListView.builder(
                    itemCount: widget.sales_persons?.length ??
                        widget.cutomer?.length,
                    itemBuilder: (context, index) {
                      final cus = widget.cutomer?[index];
                      final sp = widget.sales_persons?[index];
                      return SizedBox(
                        height: 60,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          color: ConstColors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("${index + 1}", style: const TextStyle(
                                      fontSize: 18,
                                      fontFamily: 'avenirMedium.ttf',
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black),),
                                  SizedBox(
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width * 0.6,
                                    child: Text(
                                      sp?.salesPersonName ??
                                          cus?.customerName ?? '0',
                                      maxLines: 3,
                                      textAlign: TextAlign.start,
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontFamily: 'avenirMedium.ttf',
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black),
                                    ),
                                  ),

                                  Text(
                                    sp?.salesPerson.toString() ??
                                        cus?.customer.toString() ?? '0',
                                    maxLines: 3,
                                    textAlign: TextAlign.start,
                                    style: const TextStyle(
                                        fontSize: 14,
                                        fontFamily: 'avenirMedium.ttf',
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black),
                                  ),
                                ]
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            );
          }
      ),
    );
  }
}


