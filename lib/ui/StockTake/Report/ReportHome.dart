import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/controller/Auditorobservationcontrollers.dart';
import 'package:retail_audit_app/controller/ImprestControllers.dart';
import 'package:retail_audit_app/models/ItemsDetail_Model.dart';
import 'package:retail_audit_app/models/ModelForCashsaleupdate.dart';
import 'package:retail_audit_app/models/ReportModel.dart';
import 'package:retail_audit_app/services/shared_pref_service.dart';
import 'package:retail_audit_app/ui/StockTake/CashSale/Cash%20Sale.dart';
import 'package:retail_audit_app/ui/StockTake/Imprest/Imprest.dart';
import 'package:retail_audit_app/ui/StockTake/SocktakeHome/Stocktakehome.dart';

import '../../../constants/constants.dart';
import '../../../controller/BranchController.dart';
import '../../../controller/ReportHomeController.dart';
import '../../../models/DivisionModel.dart';
import '../../../models/MasterBranchdetails.dart';
import '../AuditorObservation/AddObservation.dart';
import '../AuditorObservation/getAuditorObservationlist.dart';
import '../SocktakeHome/stocktake report.dart';

class ReportHomeScreen extends StatefulWidget {
  String? StartDate;
  String? EndDate;
  String? Branch_id;
  ReportHomeScreen({this.StartDate,this.EndDate,this.Branch_id});
  @override
  State<ReportHomeScreen> createState() => _ReportHomeScreenState();
}

class _ReportHomeScreenState extends State<ReportHomeScreen> {
  List<BranchModel> BranchList = [];
  List<MasterBranchdetails> reportList = [];
  BranchModel? Branch;
  MasterBranchdetails? Branchdetails;
  String fromDate = "";
  String? selectedStatus;
  List<String> Statuslist = ["APPROVED", "CREATED", "PENDING"];

  String ToDate = "";
  TextEditingController BranchController1 = TextEditingController();
  final TextEditingController searchController = TextEditingController();
  List<REPORTMODEL> provider = [];

  @override
  void initState() {
    super.initState();
reportList.clear();
    // Provider.of<ReportHomeController>(context, listen: false)
    //    .getMasterBranch();
    // Call async function after the widget is built
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      loadBranches();
    });
  }

  void loadBranches() async {
    final result = await Provider.of<BranchController>(context, listen: false)
        .getAuditorBranchReport(); // this should return List<MasterBranchdetails>

    setState(() {
      BranchList = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade300, // Background color
      appBar: AppBar(
        // iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        title: Text("Report",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        centerTitle: true,

        leading: IconButton(
          onPressed: (){
           //List<dynamic>items= Provider.of<ImprestControllers>(context,listen: false).Itemsfrom;
            Navigator.pushReplacement(context,MaterialPageRoute(builder: (context) => StockTakeHome(),));
          },
          icon: Icon(Icons.arrow_back,color: Colors.white,),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          // mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Dropdown Filtersxc
            SizedBox(height: 10,),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      await AppPreferences.removeKey(AppPreferences.fromdate);
                      if (pickedDate != null) {
                        setState(() {
                          fromDate =
                          "${pickedDate.day}-${pickedDate.month}-${pickedDate
                              .year}";
                        });
                        // First clear the previous value
        
        
                        // Then set the new value
                        await AppPreferences.setString(
                            AppPreferences.fromdate, fromDate);
                      }
                    },
                    child: Container(
                      height: 30,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: ConstColors.greyColor2,
                      ),
                      child: Center(
                        child: Text(
                          fromDate.isEmpty ? "From Date" : fromDate,
                          style: TextStyle(
                            color: ConstColors.black,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () async {
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime(2000),
                        lastDate: DateTime(2101),
                      );
                      AppPreferences.removeKey(AppPreferences.fromdate);
                      if (pickedDate != null) {
                        setState(() {
                          ToDate =
                          "${pickedDate.day}-${pickedDate.month}-${pickedDate
                              .year}";
                        });
                        AppPreferences.setString(AppPreferences.todate, ToDate);
                      }
                    },
                    child: Container(
                      height: 30,
                      width: 150,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: ConstColors.greyColor2,
                      ),
                      child: Center(
                        child: Text(
                          ToDate.isEmpty ? "To Date" : ToDate,
                          style: TextStyle(
                            color: ConstColors.black,
                            fontSize: 9,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
        
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                      height: 30,
                      width: 150,
                      padding: EdgeInsets.symmetric(horizontal: 2),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(9),
                        color: ConstColors.greyColor2,
                      ),
                      child: Consumer<BranchController>(
                        builder: (context, ar, child) {
                          if (ar.isLoading) {
                            return Center(
                              child: CircularProgressIndicator(color: Colors
                                  .blue),
                            );
                          } else {
                            return DropdownButtonHideUnderline(
                              child: DropdownButton2<BranchModel>(
        
                                isExpanded: true,
        
                                hint: Container(
                                  alignment: Alignment.center,
                                  child: Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: Text(
                                      "Branch",
                                      textAlign: TextAlign.end,
                                      style: TextStyle(
                                        fontSize: 9,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                                value: Branch,
                                items: BranchList.map((branch) {
                                  return DropdownMenuItem<BranchModel>(
                                    value: branch,
                                    child: Text(
                                      branch.branchName?.toString() ?? "No Name",
                                      style: TextStyle(fontSize: 9),
                                    ),
                                  );
                                }).toList(),
                                onChanged: (value) async {
                                  if (value != null) {
                                    setState(() {
                                      reportList.clear();
                                      Branch = value;
                                      print('Branch No is ${Branch?.branchNo}');
                                    });
        
                                    if (Branch!
                                        .branchNo
                                        .toString()
                                        .isNotEmpty &&
                                        fromDate.isNotEmpty &&
                                        ToDate.isNotEmpty) {
                                      reportList =
                                      await Provider.of<BranchController>(
                                          context, listen: false)
                                          .getMasterReport(
                                        Branch_id: Branch!.branchNo.toString(),
                                        fromdate: formatDate(fromDate),
                                        todate: formatDate(ToDate),
                                      );
                                    }
                                  } else {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(
                                          "Please select from date & to date")),
                                    );
                                  }
                                },
        
                                // Add search field
                                dropdownSearchData: DropdownSearchData(
                                  searchController: searchController,
                                  searchInnerWidgetHeight: 40,
                                  // 👈 required field, set height according to your design
                                  searchInnerWidget: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: TextField(
                                      controller: searchController,
                                      decoration: InputDecoration(
                                        hintText: 'Search branch...',
                                        border: OutlineInputBorder(),
                                      ),
                                    ),
                                  ),
                                  searchMatchFn: (item, searchValue) {
                                    return item.value!.branchName.toString()
                                        .toLowerCase()
                                        .contains(searchValue.toLowerCase());
                                  },
                                ),
        
        
                                dropdownStyleData: DropdownStyleData(
                                  maxHeight: 300,
                                  width: 300,
                                ),
        
                                menuItemStyleData: MenuItemStyleData(
                                  height: 30,
                                  // 👈 Reduce this number to reduce item height
                                  padding: EdgeInsets.symmetric(horizontal: 10),
                                ),
        
                              ),
                            );
                          }
                        },
                      )
        
                  ),
                  const SizedBox(width: 10),
                  Container(
                    height: 30,
                    width: 150,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(9),
                      color: ConstColors.greyColor2,
                    ),
                    child: Center(
                        child: Text(
                          "Status",
                          style: TextStyle(
                              color: ConstColors.black,
                              fontSize: 9,
                              fontWeight: FontWeight.w600),
                        )),
                  ),
                ],
              ),
            ),
        
            SizedBox(height: 20),
            // Table Header
            Container(
              color: Colors.white,
              child: _buildTableRow1(
                  context,
                  "Date",
                  "Branch Name",
                  "Stock",
                  "Observation",
                  "Imprest",
                  "Cash Sale"
              ),
            ),
            Container(
              height: MediaQuery
                  .of(context)
                  .size
                  .height * 0.733,
              // width: double.infinity,
              color: Colors.white,
              child: Consumer<BranchController>(
                builder: (context, ar, child) {
                  if (ar.isLoading) {
                    return Center(child: CircularProgressIndicator());
                  }
                 // return Text("data not Found");
                  return ListView.builder(
                    itemCount: reportList.length,
                    shrinkWrap: true,
                    padding: EdgeInsets.zero,
                    // itemExtent: 20,
                    // scrollDirection: Axis.horizontal,
                    itemBuilder: (context, index) {
                      final data = reportList[index];
                      final obsdata = Provider
                          .of<ObservationProvider>(context, listen: false)
                          .observations
                          .length;
                      print("Index $index => Imprest: ${data.imprest}");
        
                      return Container(
                        padding: EdgeInsets.all(8),
                        // REMOVE THE Expanded HERE
                        child: Row( // This Row is fine as a direct child of the Container in the ListView item
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            //SizedBox(width: 10),
                            Text(
                              "${data.datee!.toUpperCase()}",
                              textAlign: TextAlign.center,
                              style: TextStyle(fontSize: 10),
                            ),
                            SizedBox(width: 15),
                            SizedBox(
                              width: 60,
                              child: Text(
                                "${data.branchName.toString() ?? ''}",
                                textAlign: TextAlign.center,
                                // maxLines: 2,
                                // overflow: ,
                                style: TextStyle(fontSize: 10),
                              ),
                            ),
                            SizedBox(width: 15,),
                            InkWell(
                              onTap: () {
                                if(data.stockId != 0){
                                  Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      pageBuilder: (context, animation,
                                          secondaryAnimation) =>
                                          ProductTableScreen(
                                            branch_id: "",
                                            store_id: '',
                                            sdate: '',
                                            edate: '',
                                            item_code_2: '',
                                            item_code1: '',
                                            stock_id: data.stockId.toString(),
                                            BranchName: data.branchName.toString(),
                                          ),
                                    ),
                                  );
                                }else{
                                  Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      pageBuilder: (context, animation,
                                          secondaryAnimation) =>
                                          ProductTableScreen(
                                            branch_id: Branch!.branchNo.toString(),
                                            store_id: '',
                                            sdate: fromDate,
                                            edate: ToDate,
                                            item_code_2: '',
                                            item_code1: '',
                                            stock_id: data.stockId.toString(),
                                          ),
                                    ),
                                  );
                                }
                              },
                              child: _buildIcon(data.stockId != 0),
                            ),
                            SizedBox(width: 35,),
                            SizedBox(
                              child: InkWell(
                                onTap: () {
                                  if (data.observation != null && data.observation! > 0) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ObservationListScreen(Stock_id: data.stockId),
                                      ),
                                    );
                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AuditObservationScreen(Stock_id: data.stockId),
                                      ),
                                    );
                                  }
                                },
                                child: _buildIcon(data.observation != null && data.observation! > 0),
                              ),
                            ),
        
                            SizedBox(width: 37,),
                            InkWell(
                                onTap: () {
                                  if (data.imprest != 0) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ImprestScreen(
                                              edate: '',
                                              branch_id: '',
                                              sdate: '',
                                              Stock_id: data.stockId.toString(),
                                            ),
                                      ),
                                    );
                                  } else {
                                    if ((fromDate == '') && (ToDate == '')) {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text(
                                            'Please select from Date And To Date')),
                                      );
                                      return;
                                    }
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            ImprestScreen(
                                              edate: formatDate(
                                                  ToDate.toString()),
                                              branch_id: Branch?.branchNo
                                                  .toString() ?? '',
                                              sdate: formatDate(
                                                  fromDate.toString()),
                                              Stock_id: data.stockId.toString(),
                                            ),
                                      ),
                                    );
                                  }
                                },
                                child: _buildIcon(
                                    data.imprest != 0 ? true : false)
        
                            ),
                            SizedBox(width: 30,),
                            InkWell(
        
                              onTap: () {
                                double cashSale = double.tryParse(
                                    data.cashBalance.toString()) ?? 0.0;
        
        
                                if (cashSale == 0.0) {
                                  if ((fromDate == '') && (ToDate == '')) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text(
                                          'Please select from date')),
                                    );
                                    return;
                                  }
                                  print("Navigating with date range");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          CashSale(
                                            Store_id: "",
                                            branch_id: Branch?.branchNo ?? '',
                                            startdate: formatDate(fromDate),
                                            enddate: formatDate(ToDate),
                                            Stock_id: data.stockId.toString(),
                                          ),
                                    ),
                                  );
                                }
        
        
                                if (cashSale > 0.0) {
                                  print(
                                      "Navigating with stockId: ${data.stockId}");
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          CashSale(
                                            Store_id: '',
                                            branch_id: '',
                                            startdate: '',
                                            enddate: '',
                                            Stock_id: data.stockId.toString(),
                                          ),
                                    ),
                                  );
                                }
                              },
        
                              child: _buildIcon(
                                  data.cashBalance != 0 ? true : false),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
            // Expanded(
            //   flex: 12,
            //   child: Container(
            //     color: Colors.white,
            //     child: Consumer<BranchController>(
            //       builder: (context, ar, child) {
            //         if (ar.isLoading) {
            //           return Center(child: CircularProgressIndicator());
            //         }
            //         return ListView.builder(
            //           itemCount: ar.reportmaster.length,
            //           shrinkWrap: true,
            //           padding: EdgeInsets.zero,
            //           itemBuilder: (context, index) {
            //             final data = ar.reportmaster[index];
            //             final obsdata = Provider.of<ObservationProvider>(context, listen: false).observations.length;
            //             print("Index $index => Imprest: ${data.imprest}");
            //
            //             return Container(
            //               padding: EdgeInsets.all(8),
            //               child: Expanded(
            //                 flex: 12,
            //                 child: Row(
            //                   mainAxisAlignment: MainAxisAlignment.start,
            //                   children: [
            //                     SizedBox(width: 10),
            //                     Text(
            //                       "${data.datee!.toUpperCase()}",
            //                       textAlign: TextAlign.center,
            //                       style: TextStyle(fontSize: 10),
            //                     ),
            //                     SizedBox(width: 25),
            //                     Expanded(
            //                       child: Text(
            //                         "${data.branchName ?? ''}",
            //                         textAlign: TextAlign.center,
            //                         style: TextStyle(fontSize: 10),
            //                       ),
            //                     ),
            //                     Expanded(
            //                       child: InkWell(
            //                         onTap: () {
            //                           Navigator.push(
            //                             context,
            //                             PageRouteBuilder(
            //                               pageBuilder: (context, animation, secondaryAnimation) =>
            //                                   ProductTableScreen(
            //                                     branch_id: "",
            //                                     store_id: '',
            //                                     sdate: '',
            //                                     edate: '',
            //                                     item_code_2: '',
            //                                     item_code1: '',
            //                                     stock_id: data.stockId.toString(),
            //                                   ),
            //                             ),
            //                           );
            //                         },
            //                         child: Text(
            //                           "${data.stockId ?? '0'}",
            //                           textAlign: TextAlign.center,
            //                           style: TextStyle(fontSize: 10),
            //                         ),
            //                       ),
            //                     ),
            //                     Expanded(
            //                       child: InkWell(
            //                         onTap: () {
            //                           Navigator.push(
            //                             context,
            //                             MaterialPageRoute(builder: (context) => AuditObservationScreen()),
            //                           );
            //                         },
            //                         child: _buildIcon(obsdata > 0),
            //                       ),
            //                     ),
            //                     InkWell(
            //                       onTap: () {
            //                        if (data.imprest != 0) {
            //                           Navigator.push(
            //                             context,
            //                             MaterialPageRoute(
            //                               builder: (context) => ImprestScreen(
            //                                 edate: '',
            //                                 branch_id: '',
            //                                 sdate: '',
            //                                 Stock_id: data.stockId.toString(),
            //                               ),
            //                             ),
            //                           );
            //
            //                         }else{
            //                          if ((fromDate == '' ) && (ToDate == '' )) {
            //                            ScaffoldMessenger.of(context).showSnackBar(
            //                              SnackBar(content: Text('Please select from Date And To Date')),
            //                            );
            //                            return;
            //                            // ScaffoldMessenger.of(context).showSnackBar(
            //                            //   SnackBar(content: Text('Please select from date')),
            //                            // );
            //                          }
            //                          Navigator.push(
            //                            context,
            //                            MaterialPageRoute(
            //                              builder: (context) => ImprestScreen(
            //                                edate: formatDate(ToDate.toString()),
            //                                branch_id: Branch?.branchNo.toString() ?? '',
            //                                sdate: formatDate(fromDate.toString()),
            //                                Stock_id: data.stockId.toString(),
            //                              ),
            //                            ),
            //                          );
            //                        }
            //
            //                       },
            //                       child: _buildIcon(data.imprest != 0 ? true : false)
            //
            //                     ),
            //                     Expanded(
            //                       child: InkWell(
            //
            //                           onTap: () {
            //                             double cashSale = double.tryParse(data.cashBalance.toString()) ?? 0.0;
            //
            //
            //                             if (cashSale == 0.0) {
            //                               if ((fromDate == '' ) && (ToDate == '' )) {
            //                                 ScaffoldMessenger.of(context).showSnackBar(
            //                                   SnackBar(content: Text('Please select from date')),
            //                                 );
            //                                 return;
            //                                 // ScaffoldMessenger.of(context).showSnackBar(
            //                                 //   SnackBar(content: Text('Please select from date')),
            //                                 // );
            //                               }
            //                                 print("Navigating with date range");
            //                                 Navigator.push(
            //                                   context,
            //                                   MaterialPageRoute(
            //                                     builder: (context) => CashSale(
            //                                       Store_id: "",
            //                                       branch_id: Branch?.branchNo ?? '',
            //                                       startdate:formatDate(fromDate),
            //                                       enddate: formatDate(ToDate),
            //                                       Stock_id: data.stockId.toString(),
            //                                     ),
            //                                   ),
            //                                 );
            //                               }
            //
            //
            //                             if (cashSale > 0.0) {
            //                               print("Navigating with stockId: ${data.stockId}");
            //                               Navigator.push(
            //                                 context,
            //                                 MaterialPageRoute(
            //                                   builder: (context) => CashSale(
            //                                     Store_id: '',
            //                                     branch_id: '',
            //                                     startdate: '',
            //                                     enddate: '',
            //                                     Stock_id: data.stockId.toString(),
            //                                   ),
            //                                 ),
            //                               );
            //                             }
            //                           },
            //
            //                           child: _buildIcon(data.cashBalance != 0 ? true : false),
            //                       ),
            //                     ),
            //                   ],
            //                 ),
            //               ),
            //             );
            //           },
            //         );
            //       },
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  // Dropdown Widget

  Widget _buildStatusDropdown(String title) {
    return Container(
      width: 150,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton2<String>(
          isExpanded: true,
          hint: Text(title),
          value: selectedStatus,
          items: Statuslist.map((branch) {
            return DropdownMenuItem<String>(
              value: branch,
              child: Text(branch ?? "No Name"),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() {
                selectedStatus = value;
              });
              // value.status=
            }
          },
          // dropdownMaxHeight: 200, // control max height
          dropdownStyleData: DropdownStyleData(
            maxHeight: 200,
          ),
          menuItemStyleData: MenuItemStyleData(
            height: 50, // set height per item
          ),
        ),
      ),
    );
  }


  String formatDate(String inputDate) {
    try {
      // Parse from 'dd-MM-yyyy' or 'd-M-yyyy'
      DateTime date = DateTime.parse(
        inputDate
            .split('-')
            .reversed
            .map((e) => e.padLeft(2, '0'))
            .join('-'),
      );

      // Format to 'dd-MMM-yy'
      String formattedDate = "${date.day.toString().padLeft(2, '0')}-"
          "${_monthAbbreviation(date.month)}-"
          "${date.year.toString().substring(2)}";

      return formattedDate;
    } catch (e) {
      return "Invalid date";
    }
  }

  String _monthAbbreviation(int month) {
    const months = [
      'jan', 'feb', 'mar', 'apr', 'may', 'Jun',
      'jul', 'aug', 'sep', 'oct', 'nov', 'dec'
    ];
    return months[month - 1];
  }


  String formatDate1(String inputDate) {
    try {
      // Parse from 'dd-MMM-yy' (like '12-may-25') -- case-insensitive parsing
      DateTime date = DateFormat('dd-MMM-yy').parseLoose(inputDate);

      // Format to 'dd-MMM-yy' with capitalized month (like '12-May-25')
      String formattedDate = DateFormat('dd-MMM-yy').format(date);

      return formattedDate.toUpperCase();
    } catch (e) {
      return "Invalid date";
    }
  }
  Widget _buildTableRow1(
      BuildContext context,
      String date,
      String branch,
      String stock,
      String observation,
      String imprest,
      String cashSale,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              date,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          SizedBox(width: 9,),
          Expanded(
            flex: 3,
            child: Text(
              branch,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              stock,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              observation,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              imprest,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            flex: 2,
            child: Text(
              cashSale,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  //
  // Widget _buildTableRow1(context, String date, String branch, String stock,
  //     String observation,
  //     String imprest, String cashSale,) {
  //   return Container(
  //     child: Row(
  //       mainAxisAlignment: MainAxisAlignment.start,
  //       children: [
  //         SizedBox(width: 10,),
  //         Text(
  //           date,
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(width: 40,),
  //         Text(
  //           branch,
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(width: 10,),
  //         Text(
  //           stock,
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(width: 20,),
  //         Text(
  //           observation,
  //           textAlign: TextAlign.end,
  //           style: TextStyle(fontSize: 8, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(width: 20,),
  //         Text(
  //           imprest,
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
  //         ),
  //         SizedBox(width: 10,),
  //         Text(
  //           cashSale,
  //           textAlign: TextAlign.center,
  //           style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  String convertToCustomFormat(String rawDate) {
    try {
      DateTime parsed = DateFormat('dd-MM-yyyy').parse(rawDate);
      String formatted = DateFormat('dd-MMM-yy').format(parsed); // 12-May-25
      return formatted.toUpperCase(); // 12-may-25
    } catch (e) {
      return 'Invalid date';
    }
  }

// Check Mark & Cross Icon
  Widget _buildIcon(bool status) {
    return Icon(status ? Icons.check : Icons.close,
        color: status ? Colors.green : Colors.red);
  }
}
