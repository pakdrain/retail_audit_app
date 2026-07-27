import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/services/formater.dart';
import 'package:retail_audit_app/ui/screens/DbmsForm.dart';


import 'package:retail_audit_app/ui/screens/availability_report_screen.dart';

import 'package:retail_audit_app/ui/screens/surveyreport_screen.dart';

import '../../controller/survey&availability_controller.dart';
import '../../controller/survey_controller.dart';
import '../../services/shared_pref_service.dart';
import '../StockTake/SocktakeHome/Stocktakehome.dart';
import 'Special_Survey_report.dart';
import 'Stock_report_Screen.dart';
import 'add_Dbms_Report.dart';
import 'add_stocktake_screen.dart';
import 'addavailibility_screen.dart';
import 'addsurey_screen.dart';
import 'audit_reports_screen.dart';
import 'auditor_screen.dart';
import 'login_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  // HomeScreen({required this.surveyDetails, super.key});
  // SurveyDetails surveyDetails;
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _appVersion = '';
  Future<void> _loadAppVersion() async {
    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion = packageInfo.version; // You can also include buildNumber
    });
  }
  @override
  void initState() {
    _loadAppVersion();
    Provider.of<AvailabilityController>(context, listen: false)
        .getAvailabilityDetails();
    Provider.of<RetailAuditController>(context, listen: false)
        .getSurveyDetails();
    Provider.of<BothController>(context, listen: false).getSABothData();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String? userId = AppPreferences.getString(AppPreferences.userID);
    //final  data = widget.surveyDetails;
    SurveyDetails? surveyDetails;
    return Scaffold(
        appBar: AppBar(
            automaticallyImplyLeading: false,
            toolbarHeight: 40,
            title: const Padding(
              padding: EdgeInsets.only(left: 15),
              child: Text(
                'Home',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'avenirMedium.ttf'),
              ),
            ),

            actions: [
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: PopupMenuButton<String>(
                  // This is the widget that will be displayed and tapped to open the menu
                  child: Text(
                    // Assuming 'userId' is a variable accessible in this scope
                    "$userId",
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                        color: ConstColors.white,
                        fontSize: 16,
                        fontFamily: 'avenirMedium.ttf', // Ensure this font is properly loaded
                        fontWeight: FontWeight.bold),
                  ),
                  onSelected: (value) async {
                    if (value == 'logout') {
                      // Clear user ID and password from SharedPreferences
                      await AppPreferences.removeKey(AppPreferences.userID);
                      await AppPreferences.removeKey(AppPreferences.pass);

                      // Navigate to the LoginScreen and clear the navigation stack
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                            (Route<dynamic> route) => false, // This ensures all previous routes are removed
                      );

                      // You might want to show a SnackBar or toast message
                      // ScaffoldMessenger.of(context).showSnackBar(
                      //   const SnackBar(content: Text('Logged out successfully!')),
                      // );
                    }
                  },
                  itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                    const PopupMenuItem<String>(
                      value: 'logout',
                      child: Row(
                        children: [
                          Icon(Icons.logout, color: Colors.red),
                          SizedBox(width: 8),
                          Text('Logout'),
                        ],
                      ),
                    ),
                     PopupMenuItem<String>(
                      value: 'Appversion',
                      child: Row(
                        children: [
                          Icon(Icons.update, color: Colors.red),
                          SizedBox(width: 8),
                          Text('${_appVersion}'),
                        ],
                      ),
                    ),
                    // Add other menu items here if needed
                    // const PopupMenuItem<String>(
                    //   value: 'profile',
                    //   child: Text('Profile'),
                    // ),
                  ],
                  offset: const Offset(0, 40), // Adjust the vertical offset of the menu
                  // You can customize the color, elevation, etc. of the menu here
                  color: ConstColors.white, // Background color of the popup menu
                  elevation: 8, // Shadow beneath the popup menu
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8), // Rounded corners for the menu
                  ),
                ),
              )
              // Padding(
              //   padding: const EdgeInsets.only(right: 15),
              //   child: Text(
              //     "$userId",
              //     textAlign: TextAlign.justify,
              //     style: const TextStyle(
              //         color: ConstColors.white,
              //         fontSize: 16,
              //         fontFamily: 'avenirMedium.ttf',
              //         fontWeight: FontWeight.bold),
              //   ),
              // )
            ],
            backgroundColor: ConstColors.greenColor),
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
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: Container(
                          decoration: BoxDecoration(
                              color: Colors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 5,
                                  blurRadius: 6,
                                  offset: const Offset(
                                      0, 3), // changes position of shadow
                                ),
                              ],
                              borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(100),
                                  topLeft: Radius.circular(12),
                                  bottomLeft: Radius.circular(12),
                                  bottomRight: Radius.circular(12))),
                          width: MediaQuery.of(context).size.width * 0.89,
                          child: Column(
                            children: [
                              Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Expanded(
                                      child: Consumer<RetailAuditController>(
                                        builder: (context, survey, _) {
                                          if (survey.surveyDetailList.isEmpty) {
                                            return const SizedBox(
                                                height: 5,
                                                width: 5,
                                                child:
                                                CircularProgressIndicator()); // or any other placeholder widget
                                          }
                                          return Column(
                                            children: [
                                              Center(
                                                child: DecoratedBox(
                                                  decoration:
                                                  const BoxDecoration(
                                                      shape:
                                                      BoxShape.circle,
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: ConstColors
                                                                .blueColor,
                                                            blurRadius: 14,
                                                            spreadRadius: -10,
                                                            offset:
                                                            Offset(0, 0),
                                                            blurStyle:
                                                            BlurStyle.outer)
                                                      ]),
                                                  child:
                                                  CircularPercentIndicator(
                                                    radius: 60,
                                                    backgroundWidth: 12,
                                                    lineWidth: 12,
                                                    percent: (survey
                                                        .surveyDetailList
                                                        .first
                                                        .total!
                                                        .toDouble() /
                                                        100)
                                                        .clamp(0.0, 0.56),
                                                    progressColor:
                                                    ConstColors.greenColor,
                                                    backgroundColor:
                                                    ConstColors.blueColor,
                                                    circularStrokeCap:
                                                    CircularStrokeCap.round,
                                                    center: Text(
                                                      ValueFormatter
                                                          .formatPrice(survey
                                                          .surveyDetailList
                                                          .first
                                                          .total!),
                                                      style: const TextStyle(
                                                          fontSize: 25,
                                                          fontFamily:
                                                          'avenirMedium.ttf',
                                                          fontWeight:
                                                          FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const Text(
                                                'Survey',
                                                style: TextStyle(
                                                    fontSize: 15,
                                                    fontFamily:
                                                    'avenirMedium.ttf',
                                                    fontWeight:
                                                    FontWeight.bold),
                                              )
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                    Expanded(
                                      child: Consumer<AvailabilityController>(
                                        builder:
                                            (context, availabilityDetail, _) {
                                          if (availabilityDetail
                                              .availabilityDataList.isEmpty) {
                                            return const SizedBox(
                                                height: 15,
                                                width: 15,
                                                child:
                                                CircularProgressIndicator()); // or any other placeholder widget
                                          }
                                          return Column(
                                            children: [
                                              Center(
                                                child: DecoratedBox(
                                                  decoration:
                                                  const BoxDecoration(
                                                      shape:
                                                      BoxShape.circle,
                                                      boxShadow: [
                                                        BoxShadow(
                                                            color: ConstColors
                                                                .blueColor,
                                                            blurRadius: 12,
                                                            spreadRadius: -10,
                                                            offset:
                                                            Offset(0, 0),
                                                            blurStyle:
                                                            BlurStyle.outer)
                                                      ]),
                                                  child:
                                                  CircularPercentIndicator(
                                                    radius: 60,
                                                    backgroundWidth: 12,
                                                    lineWidth: 12,
                                                    percent: (availabilityDetail
                                                        .availabilityDataList
                                                        .first
                                                        .total!
                                                        .toDouble() /
                                                        100)
                                                        .clamp(0.0, 0.6),
                                                    progressColor:
                                                    ConstColors.greenColor,
                                                    backgroundColor:
                                                    ConstColors.blueColor,
                                                    circularStrokeCap:
                                                    CircularStrokeCap.round,
                                                    center: Text(
                                                      ValueFormatter.formatPrice(
                                                          availabilityDetail
                                                              .availabilityDataList
                                                              .first
                                                              .total!),
                                                      style: const TextStyle(
                                                          fontSize: 25,
                                                          fontFamily:
                                                          'avenirMedium.ttf',
                                                          fontWeight:
                                                          FontWeight.bold),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const Text(
                                                'Availability',
                                                style: TextStyle(
                                                    fontSize: 14,
                                                    fontFamily:
                                                    'avenirMedium.ttf',
                                                    fontWeight:
                                                    FontWeight.bold),
                                              )
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Divider(
                                thickness: 1.5,
                                color: Colors.blueGrey,
                              ),
                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceEvenly,
                                children: [
                                  Consumer<RetailAuditController>(
                                      builder: (context, surveydata, _) {
                                        if (surveydata.surveyDetailList.isEmpty) {
                                          return const SizedBox(
                                              height: 15,
                                              width: 15,
                                              child:
                                              CircularProgressIndicator()); // or any other placeholder widget
                                        }
                                        return Column(
                                          children: [
                                            GestureDetector(
                                                onTap: () {
                                                  Fluttertoast.showToast(
                                                      msg: "Auditor Survey Report",
                                                      gravity: ToastGravity.CENTER,
                                                      timeInSecForIosWeb: 3,
                                                      backgroundColor: ConstColors
                                                          .orange.shade600,
                                                      textColor: Colors.black,
                                                      fontSize: 20.0);
                                                },
                                                child: const Text(
                                                  'ASR',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontFamily:
                                                      'avenirMedium.ttf',
                                                      fontWeight: FontWeight.bold),
                                                )),
                                            LinearPercentIndicator(
                                              lineHeight: 10,
                                              width: 80,
                                              // percent: 0.52,
                                              percent: (surveydata.surveyDetailList
                                                  .first.customer!
                                                  .toDouble() /
                                                  100)
                                                  .clamp(0.0, 0.6),
                                              progressColor: ConstColors.blueColor,
                                              backgroundColor:
                                              ConstColors.greenColor,
                                              barRadius: const Radius.circular(12),
                                            ),
                                            //Text('1554', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),)
                                            Text(
                                              ValueFormatter.formatPrice(surveydata
                                                  .surveyDetailList
                                                  .first
                                                  .customer!),
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'avenirMedium.ttf',
                                                  fontSize: 18),
                                            )
                                          ],
                                        );
                                      }),
                                  Consumer<AvailabilityController>(
                                      builder: (context, availabilitydata, _) {
                                        if (availabilitydata
                                            .availabilityDataList.isEmpty) {
                                          return const SizedBox(
                                              height: 15,
                                              width: 15,
                                              child:
                                              CircularProgressIndicator()); // or any other placeholder widget
                                        }
                                        return Column(
                                          children: [
                                            GestureDetector(
                                                onTap: () {
                                                  Fluttertoast.showToast(
                                                      msg:
                                                      "Auditor Availability Report",
                                                      gravity: ToastGravity.CENTER,
                                                      timeInSecForIosWeb: 3,
                                                      backgroundColor: ConstColors
                                                          .orange.shade600,
                                                      textColor: Colors.black,
                                                      fontSize: 20.0);
                                                },
                                                child: const Text(
                                                  'AAR',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontFamily:
                                                      'avenirMedium.ttf',
                                                      fontWeight: FontWeight.bold),
                                                )),
                                            LinearPercentIndicator(
                                              lineHeight: 10,
                                              width: 80,
                                              // percent:0.6,
                                              //percent: (AvailabilityD.availabilityDList.first.customer!/100).clamp(0.0, 0.0),
                                              percent: (availabilitydata
                                                  .availabilityDataList
                                                  .first
                                                  .customer!
                                                  .toDouble() /
                                                  100)
                                                  .clamp(0.0, 0.6),
                                              progressColor: ConstColors.blueColor,
                                              backgroundColor:
                                              ConstColors.greenColor,
                                              barRadius: const Radius.circular(12),
                                            ),
                                            // Text('808', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),)

                                            Text(
                                              ValueFormatter.formatPrice(
                                                  availabilitydata
                                                      .availabilityDataList
                                                      .first
                                                      .customer!),
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'avenirMedium.ttf',
                                                  fontSize: 18),
                                            )
                                          ],
                                        );
                                      }),
                                  Consumer<BothController>(
                                      builder: (context, BothData, _) {
                                        if (BothData.sABothList.isEmpty) {
                                          return const SizedBox(
                                              height: 15,
                                              width: 15,
                                              child:
                                              CircularProgressIndicator()); // or any other placeholder widget
                                        }
                                        return Column(
                                          children: [
                                            GestureDetector(
                                                onTap: () {
                                                  Fluttertoast.showToast(
                                                      msg: "Auditor Survey Report",
                                                      gravity: ToastGravity.CENTER,
                                                      timeInSecForIosWeb: 3,
                                                      backgroundColor: ConstColors
                                                          .orange.shade600,
                                                      textColor: Colors.black,
                                                      fontSize: 20.0);
                                                },
                                                child: const Text(
                                                  'Total',
                                                  style: TextStyle(
                                                      fontSize: 14,
                                                      fontFamily:
                                                      'avenirMedium.ttf',
                                                      fontWeight: FontWeight.bold),
                                                )),
                                            LinearPercentIndicator(
                                              lineHeight: 10,
                                              width: 80,
                                              // percent: 0.52,
                                              percent: (BothData.sABothList.first
                                                  .totalRetailAuditCount!
                                                  .toDouble() /
                                                  100)
                                                  .clamp(0.0, 0.6),
                                              progressColor: ConstColors.blueColor,
                                              backgroundColor:
                                              ConstColors.greenColor,
                                              barRadius: const Radius.circular(12),
                                            ),
                                            //Text('1554', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),)
                                            Text(
                                              ValueFormatter.formatPrice(BothData
                                                  .sABothList
                                                  .first
                                                  .totalRetailAuditCount!),
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontFamily: 'avenirMedium.ttf',
                                                  fontSize: 18),
                                            )
                                          ],
                                        );
                                      }),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => const RetailAuditSurvey()),
                              );
                            },
                            child: Column(
                              children: [
                                Container(
                                  height: 155,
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
                                          'assets/images/Survey_form.png',
                                          height: 100,
                                          width: 110,
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.only(top: 8),
                                          child: Text(
                                            'Survey Report',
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
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                        const surpriseAuditSurvey()),
                                  );
                                },
                                child: Container(
                                  height: 155,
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
                                          'assets/images/availability.png',
                                          height: 100,
                                          width: 110,
                                        ),
                                        const Padding(
                                          padding: EdgeInsets.only(top: 8),
                                          child: Text(
                                            'Surprise Audit',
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
                        height: 15,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                        const StockReport()),
                                  );
                                },
                                child: Container(
                                    height: 155,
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
                                            'assets/images/audit_report.png',
                                            height: 100,
                                            width: 110,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                              'Stock Report',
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
                                        const AvailabilityReport()),
                                  );
                                },
                                child: Container(
                                    height: 155,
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
                                            'assets/images/auditor_report.png',
                                            height: 100,
                                            width: 110,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                              'Availability Report',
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
                      const SizedBox(
                        height: 15,
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [

                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) =>
                                        const StockTakeHome()),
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
                                            'assets/images/stocktake.png',
                                            height: 110,
                                            width: 110,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                              'Stock Take',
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
                                        const DbmsReport1()),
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
                                            'assets/images/stocktake.png',
                                            height: 110,
                                            width: 110,
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.only(top: 8),
                                            child: Text(
                                              'DBMS Report',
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
                      SizedBox(height: 15,),
                      Column(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) =>
                                    const AuditorScreen()),
                              );
                            },
                            child: Container(
                              height: 80,
                              width:
                              MediaQuery.of(context).size.width * 0.87,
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
                                padding: const EdgeInsets.all(10.0),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/images/auditor_report.png',
                                      height: 60,
                                      width: 60,
                                    ),
                                    const Padding(
                                      padding: EdgeInsets.only(left: 15),
                                      child: Text(
                                        'Activity Reports',
                                        style: TextStyle(
                                            fontSize: 14,
                                            fontFamily: 'avenirMedium.ttf',
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Row(
                      //   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //   children: [
                      //
                      //
                      //
                      //     Column(
                      //       children: [
                      //         GestureDetector(
                      //           onTap: () {
                      //             Navigator.push(
                      //               context,
                      //               MaterialPageRoute(
                      //                   builder: (context) =>
                      //                   const StockTakeHome()),
                      //             );
                      //           },
                      //           child: Container(
                      //               height: 160,
                      //               width:
                      //               MediaQuery.of(context).size.width * 0.4,
                      //               decoration: BoxDecoration(
                      //                   color: Colors.white,
                      //                   boxShadow: [
                      //                     BoxShadow(
                      //                       color: Colors.grey.withOpacity(0.5),
                      //                       spreadRadius: 5,
                      //                       blurRadius: 6,
                      //                       offset: const Offset(0,
                      //                           3), // changes position of shadow
                      //                     ),
                      //                   ],
                      //                   borderRadius: const BorderRadius.all(
                      //                       Radius.circular(12))),
                      //               child: Padding(
                      //                 padding: const EdgeInsets.all(8.0),
                      //                 child: Column(
                      //                   mainAxisAlignment:
                      //                   MainAxisAlignment.center,
                      //                   children: [
                      //                     Image.asset(
                      //                       'assets/images/stocktake.png',
                      //                       height: 110,
                      //                       width: 110,
                      //                     ),
                      //                     const Padding(
                      //                       padding: EdgeInsets.only(top: 8),
                      //                       child: Text(
                      //                         'Stock Take',
                      //                         style: TextStyle(
                      //                             fontSize: 14,
                      //                             fontFamily:
                      //                             'avenirMedium.ttf',
                      //                             fontWeight: FontWeight.bold),
                      //                       ),
                      //                     )
                      //                   ],
                      //                 ),
                      //               )),
                      //         ),
                      //       ],
                      //     ),
                      //   ],
                      // ),
                      // TextButton(onPressed: (){
                      //   Navigator.push(context,  MaterialPageRoute(
                      //       builder: (context) =>
                      //           AddStock()));
                      // }, child: Text("Stock Take")),
                      SizedBox(height: 20,)
                    ],
                  ),
                ));
          },
        ));
  }
}