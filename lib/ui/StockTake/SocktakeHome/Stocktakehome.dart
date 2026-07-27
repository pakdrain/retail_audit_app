import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/services/formater.dart';
import 'package:retail_audit_app/stock/Module/report/pages/report.dart';

import '../../../controller/survey&availability_controller.dart';
import '../../../controller/survey_controller.dart';
import '../../../services/shared_pref_service.dart';
import '../../../stock/Module/StockTake/pages/stocktake_page.dart';
import '../CashSale/Cash Sale.dart';
import '../Imprest/Imprest.dart';
import '../Report/ReportHome.dart';
import '../Report/Reports.dart';
import 'Surveystockdetails.dart';


class StockTakeHome extends StatefulWidget {
  const StockTakeHome({super.key});

  // HomeScreen({required this.surveyDetails, super.key});
  // SurveyDetails surveyDetails;
  @override
  State<StockTakeHome> createState() => _StockTakeHomeState();
}
class _StockTakeHomeState extends State<StockTakeHome> {
  @override
  void initState() {
    Provider.of<AvailabilityController>(context, listen: false)
        .getAvailabilityDetails();
    Provider.of<RetailAuditController>(context, listen: false)
        .getSurveyDetails();
    Provider.of<BothController>(context, listen: false).getSABothData();
    super.initState();
  }
  void _showNavigationRestrictionDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with icon
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.directions_walk_rounded,
                    size: 40,
                    color: Colors.orange[800],
                  ),
                ),

                const SizedBox(height: 20),

                // Title
                const Text(
                  "Workflow Restriction",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                  ),
                ),

                const SizedBox(height: 15),

                // Content
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(
                        text: "The Imprest screen cannot be accessed directly.\n\n",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.blueGrey,
                        ),
                      ),
                      const TextSpan(
                        text: "Please follow the proper workflow:\n\n",
                      ),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.assignment_ind, size: 18, color: Colors.blue),
                            SizedBox(width: 8),
                            Text("1. Start with Stock Take Form"),
                          ],
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.store, size: 18, color: Colors.green),
                            SizedBox(width: 8),
                            Text("2. Select Branch"),
                          ],
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.calendar_today, size: 18, color: Colors.purple),
                            SizedBox(width: 8),
                            Text("3. Choose Date Range"),
                          ],
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.attach_money, size: 18, color: Colors.amber),
                            SizedBox(width: 8),
                            Text(maxLines: 2,"4. Then access to Imprest"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                // Action button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Optionally navigate to proper starting point
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => AuditorLoginScreen()));
                    },
                    child: const Text(
                      "Got it! Take me back To Home",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  void _showNavigationRestrictionCashSaleDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Header with icon
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.orange[50],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.directions_walk_rounded,
                    size: 40,
                    color: Colors.orange[800],
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  "Workflow Restriction",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.blueGrey,
                  ),
                ),
                const SizedBox(height: 15),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      height: 1.5,
                    ),
                    children: [
                      TextSpan(
                        text: "The Cash screen cannot be accessed directly.\n\n",
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.blueGrey,
                        ),
                      ),
                      const TextSpan(
                        text: "Please follow the proper workflow:\n\n",
                      ),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.assignment_ind, size: 18, color: Colors.blue),
                            SizedBox(width: 8),
                            Text("1. Start with Stock Take Form"),
                          ],
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.store, size: 18, color: Colors.green),
                            SizedBox(width: 8),
                            Text("2. Select Branch"),
                          ],
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.calendar_today, size: 18, color: Colors.purple),
                            SizedBox(width: 8),
                            Text("3. Choose Date Range"),
                          ],
                        ),
                      ),
                      const TextSpan(text: "\n"),
                      WidgetSpan(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.attach_money, size: 18, color: Colors.amber),
                            SizedBox(width: 8),
                            Text(maxLines: 2,"4. Then access to Cash Sale"),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                // Action button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue[600],
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      elevation: 0,
                    ),
                    onPressed: () {
                      Navigator.of(context).pop();
                      // Optionally navigate to proper starting point
                      // Navigator.push(context, MaterialPageRoute(builder: (_) => AuditorLoginScreen()));
                    },
                    child: const Text(
                      "Got it! Take me back To Home",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    String? userId = AppPreferences.getString(AppPreferences.userID);
    //final  data = widget.surveyDetails;
    SurveyDetails? surveyDetails;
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
          iconTheme: const IconThemeData(color: Colors.white),
          backgroundColor: ConstColors.greenColor,
          elevation: 0.0,
          title: const Text(
            "Stock Take",
            style: TextStyle(
                color: ConstColors.white,
                fontSize: 16,
                fontWeight: FontWeight.w700,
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
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => const StocktakePage()),
                                );
                              },
                              child: Column(
                                children: [
                                  Container(
                                    height: 160,
                                    width:
                                    MediaQuery.of(context).size.width * 0.4,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 5,
                                            blurRadius: 6,
                                            offset: const Offset(0,
                                                3), // changes position of shadow
                                          ),
                                        ],
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(12))),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/stock take form.png',
                                            height: 110,
                                            width: 110,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                              'Stock Take Form',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: 'avenirMedium.ttf',
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () =>_showNavigationRestrictionCashSaleDialog(context),
                                  child: Container(
                                    height: 160,
                                    width:
                                    MediaQuery.of(context).size.width * 0.4,
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.grey.withOpacity(0.5),
                                            spreadRadius: 5,
                                            blurRadius: 6,
                                            offset: const Offset(0,
                                                3), // changes position of shadow
                                          ),
                                        ],
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(12))),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            'assets/images/cah Sale.png',
                                            height: 110,
                                            width: 110,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                              'Cash Sale',
                                              style: TextStyle(
                                                  fontSize: 14,
                                                  fontFamily: 'avenirMedium.ttf',
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 22,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () =>_showNavigationRestrictionDialog(context),
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //       builder: (context) =>
                                    //        ImprestScreen()),
                                    // );
                                  child: Container(
                                      height: 160,
                                      width:
                                      MediaQuery.of(context).size.width * 0.4,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 5,
                                              blurRadius: 6,
                                              offset: const Offset(0,
                                                  3), // changes position of shadow
                                            ),
                                          ],
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(12))),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              'assets/images/Imprest.png',
                                              height: 110,
                                              width: 110,
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.only(top: 8),
                                              child: Text(
                                                'Imprest',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily:
                                                    'avenirMedium.ttf',
                                                    fontWeight: FontWeight.bold),
                                              ),
                                            )
                                          ],
                                        ),
                                      )),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) =>
                                              Reportform()),
                                    );
                                  },
                                  child: Container(
                                      height: 160,
                                      width:
                                      MediaQuery.of(context).size.width * 0.4,
                                      decoration: BoxDecoration(
                                          color: Colors.white,
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.grey.withOpacity(0.5),
                                              spreadRadius: 5,
                                              blurRadius: 6,
                                              offset: const Offset(0,
                                                  3),
                                            ),
                                          ],
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(12))),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          mainAxisAlignment:
                                          MainAxisAlignment.center,
                                          children: [
                                            Image.asset(
                                              'assets/images/Rename.png',
                                              height: 110,
                                              width: 110,
                                            ),
                                            const Padding(
                                              padding: EdgeInsets.only(top: 8),
                                              child: Text(
                                                'Reports',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily:
                                                    'avenirMedium.ttf',
                                                    fontWeight: FontWeight.bold),
                                              ),
                                            )
                                          ],
                                        ),
                                      )),
                                ),
                              ],
                            ),
                          ],
                        ),
   ],
                    ),
                  ),
                ));
          },
        ));
  }
}
