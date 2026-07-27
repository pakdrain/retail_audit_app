import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/models/availability_model.dart';
import 'package:retail_audit_app/ui/widgets/regions.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_dropdownbutton.dart';
import '../../constants/constants.dart';
import '../../controller/survey_controller.dart';
import '../../models/survey_models.dart';
import '../screens/availability_report_screen.dart';
import '../screens/surveyreport_screen.dart';
import '../widgets/reuseable_text_field.dart';
import 'filter_results_screen.dart';

class RetailAuditReports extends StatefulWidget {
  const RetailAuditReports({super.key});

  @override
  State<RetailAuditReports> createState() => _RetailAuditReportsState();
}

class _RetailAuditReportsState extends State<RetailAuditReports>
    with SingleTickerProviderStateMixin {
  SurveyData? selectSurveySalesPerson;
  SurveyData? selectSurveyCustomer;
  SurveyData? selectSurveyYear;
  SurveyData? selectSurveyDate;
  CloseCustomer? selectAvailabilitySalesPerson;
  CloseCustomer? selectAvailabilityCustomer;
  CloseCustomer? selectAvailabilityYear;
  CloseCustomer? selectAvailabilityDate;
  CloseCustomer? selectCity;
  TabController? _tabController;
  final selectSPersonController = TextEditingController();
  final selectSCustomerController = TextEditingController();
  final selectAPersonController = TextEditingController();
  final selectACustomerController = TextEditingController();
  @override
  void initState() {
    Provider.of<AvailabilityController>(context, listen: false)
        .getAvailabilityDetails();
    _tabController = TabController(length: 2, vsync: this);
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    selectSPersonController.dispose();
    selectSCustomerController.dispose();
    selectAPersonController.dispose();
    selectACustomerController.dispose();
    _tabController?.dispose();
  }

  String? quaterValue;
  CustomerType? customerType;
  //CustomerTypeF? customerTypes;
  List<String> quaterList = ["Q1", "Q2", "Q3", "Q4"];
  Regions? regions;
  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
          title: const Text(
            "Retail Audit Report",
            style: TextStyle(
                color: Colors.white,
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
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.all(8),
                  height: 45,
                  decoration: BoxDecoration(
                    color: ConstColors.greyColor2,
                    borderRadius: BorderRadius.circular(25.0),
                  ),
                  child: Theme(
                    data: theme.copyWith(
                      colorScheme: theme.colorScheme.copyWith(
                        surface: Colors.transparent,
                      ),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      indicatorSize: TabBarIndicatorSize.tab,
                      dividerColor: Colors.transparent,
                      dividerHeight: 0,
                      indicator: BoxDecoration(
                        borderRadius: BorderRadius.circular(25.0),
                        color: ConstColors.greenColor,
                      ),
                      labelStyle:
                          const TextStyle(fontFamily: 'avenirMedium.ttf'),
                      labelColor: ConstColors.white,
                      unselectedLabelColor: ConstColors.black,
                      tabs: const [
                        Tab(
                          text: 'Survey Report',
                        ),
                        Tab(text: 'Availability Report'),
                        // Tab(text: 'Rejected'),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: TabBarView(
                    physics: const NeverScrollableScrollPhysics(),
                    controller: _tabController,
                    children: const [
                      RetailAuditSurvey(),
                      AvailabilityReport(),
                    ],
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
