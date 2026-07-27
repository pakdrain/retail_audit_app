
import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:retail_audit_app/stock/Module/imprest/pages/update_imprest.dart';
import '../../../../ui/StockTake/AuditorObservation/AddObservation.dart';
import '../../../../ui/StockTake/AuditorObservation/getAuditorObservationlist.dart';
import '../../../Model/report.dart';
import '../../../repository/dropdown/dropdown.dart';
import '../../../repository/report/report.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';
import '../../../widget/customdropdown.dart';
import '../../CashSale/pages/cashstock.dart';
import '../../CashSale/pages/updatecashstock.dart';
import '../../StockForm/Pages/updatestockform.dart';
class Reportform extends StatefulWidget {
   Reportform({super.key});

  @override
  State<Reportform> createState() => _ReportformState();
}

class _ReportformState extends State<Reportform> {
  bool isLoading = false;
  final toDateController = TextEditingController();
  final fromDateController = TextEditingController();
  final BranchController = TextEditingController();
  List<DropDownValueModel> branchItems = [];
  List<ReportItem> reportData = [];
  final Set<String> revealedValues = {};
  final DivisonController = TextEditingController();
  List<DropDownValueModel> divisionItems = [];
  @override
  @override
  void initState() {
    super.initState();

    // set default dates (today and tomorrow)
    final now = DateTime.now();
    fromDateController.text = DateFormat('dd-MMM-yy').format(now);
    toDateController.text = DateFormat('dd-MMM-yy').format(now.add(const Duration(days: 1)));
    fetchDivisonDropdownData();
      loadCashData();
  }
  Future<void> loadCashData() async {
    setState(() => isLoading = true);
    final repo = ReportformRepository();
    final response = await repo.fetchreportLedger(
      branchId: BranchController.text,
      sDate: fromDateController.text,
      eDate: toDateController.text,
    );
    if (response != null) {
      setState(() {
        reportData = response.items;
      });
    }

    setState(() => isLoading = false);
  }

  void fetchDivisonDropdownData() async {
    setState(() => isLoading = true);
    final data = await AuthRepository().fetchDivionData();
    setState(() {
      divisionItems = data;
      isLoading = false;
    });
  }
  void fetchBranchDropdownData( String divisionId) async {
    setState(() => isLoading = true);
    final data = await AuthRepository().fetchBranchData(divisionId);
    setState(() {
      branchItems = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
     // appBar: CustomStocktakeAppBar(title1: "Report"),
      body: BackgroundContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 66),
            Container(
              height: 55,
              width: size.width * 0.88,
              decoration: BoxDecoration(
                color: ConstColors.amber,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  "Report",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Expanded(
                  child: ReusableTextwidgetField(
                    controller: fromDateController,
                    subtitle: "From Date",
                    isDateField: true,
                    onDatePicked: (pickedDate) {
                      final toDate = pickedDate.add(Duration(days: 1));
                      toDateController.text = DateFormat('dd-MMM-yy').format(toDate);

                        loadCashData();

                    },
                  ),
                ),

                const SizedBox(width: 2),
                Expanded(
                  child: ReusableTextwidgetField(
                    controller: toDateController,
                    subtitle: "To Date",
                    isDateField: true,
                    onDatePicked: (pickedDate) {
                      final toDate = pickedDate.add(Duration(days: 1));
                      toDateController.text = DateFormat('dd-MMM-yy').format(toDate);

                        loadCashData(); // ✅ date select ke sath reload

                    },
                  ),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  child: ReusableDropdownFieldsign(
                      items: divisionItems,
                      controller: DivisonController,
                      hint: "Select Region",
                      onChanged: (val) {
                        if (val != null) {
                          fetchBranchDropdownData(val);
                        }
                      }
                  ),
                ),
    ]),

                Row(
                  children: [
                    Expanded(
                      child: ReusableDropdownFieldsign(
                          items: branchItems,
                          controller: BranchController,
                          hint: "Select Branch",
                          onChanged: (val) {
                            if (val != null) {
                              BranchController.text = val;
                              loadCashData();
                            }
                          }
                      ),
                    ),
                  ],
                ),

            buildTable(size),
          ],
        ),
      ),
    );
  }
  Widget buildTable(Size size) {
    return Container(
      height: size.height * 0.55,
      width: size.width * 1,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            height: size.height * 0.05,
            decoration: BoxDecoration(
              color: ConstColors.amber,
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                topRight: Radius.circular(10),
              ),
            ),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            child: Row(
              children: const [
                Expanded(flex: 2,
                    child: Text('Date', style: TextStyle(color: Colors.white))),
                Expanded(flex: 3,
                    child: Text(
                        'Branch', style: TextStyle(color: Colors.white))),
                Expanded(flex: 2,
                    child: Text(
                        'Stock', style: TextStyle(color: Colors.white))),
                Expanded(flex: 2, child: Align(
                    alignment: Alignment.center,
                    child: Text('CashBala', style: TextStyle(color: Colors.white)))),
                Expanded(flex: 2, child: Align(
                    alignment: Alignment.center,
                    child: Text('Obv', style: TextStyle(color: Colors.white)))),
                Expanded(flex: 2, child: Align(
                    alignment: Alignment.center,
                    child: Text(
                        'Imp', style: TextStyle(color: Colors.white)))),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: reportData.length,
              itemBuilder: (context, index) {
                      final item = reportData[index];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 6.0, horizontal: 8),
                  child: Row(
                    children: [
                      Expanded(
                          flex: 2,
                          child: Align(
                              alignment: Alignment.center,
                              child: Text(item.datee,
                                  style: const TextStyle(
                                      color: Colors.black, fontSize: 10)))),
                      Expanded(
                          flex: 3,
                          child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text(item.branchName,
                                  style: const TextStyle(
                                      color: Colors.black, fontSize: 9)))),
                      Expanded(
                          flex: 2,
                          child: Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                  onTap: () {
                                    print("stockid: ${item.stockId}");
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => updatestockform(
                                          stockId: item.stockId,
                                          branchid: BranchController.text,
                                          fromdate: fromDateController.text,
                                          todate: toDateController.text,
                                          branchname: branchItems.isNotEmpty ? branchItems.first.name.toString() : "",
                                        ),
                                      ),
                                    );
                                  },

                                  child: buildValueIcon1('stockid_$index', item.stockId))

                          )),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.center,
                          child: InkWell(
                            onTap: () {
                              if (item.cashBalance != null && item.cashBalance! > 0) {
                                // ✅ Cash balance > 0 → Updatecashstock open
                                print("stockid ${item.stockId}");
                                print("branchid ${BranchController.text}");

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => Updatecashstock(
                                      stockId: item.stockId,
                                      branchid: BranchController.text,
                                      fromdate: fromDateController.text,
                                      todate: toDateController.text,
                                    ),
                                  ),
                                );
                              } else {

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => Cashstock(
                                      auditId:  item.stockId,
                                      branchId:item.branchId,
                                      storeId:item.stockId.toString(),
                                      fromdate: fromDateController.text,
                                      todate: fromDateController.text,
                                    ),
                                  ),
                                );
                              }
                            },
                            child: buildValueIcon(
                              'cashbalance$index',
                              item.cashBalance,
                            ),
                          ),
                        ),
                      ),

                      Expanded(
                          flex: 2,
                          child: Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                  // onTap: () {
                                  //   print("stockid$item.stockId");
                                  //   // Navigator.push(
                                  //   //   context,
                                  //     // MaterialPageRoute(
                                  //     //   builder: (context) => updatecashstock(
                                  //     //     stockId: item.stockId,
                                  //     //     branchid: BranchController.text,
                                  //     //   ),
                                  //
                                  //   //  ),
                                  // //  );
                                  // },
                                onTap: () {
                                  if (item.observation != null && item.observation! > 0) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => ObservationListScreen(Stock_id: item.stockId),
                                      ),
                                    );
                                  } else {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => AuditObservationScreen(Stock_id: item.stockId),
                                      ),
                                    );
                                  }
                                },
                                  child: buildValueIcon(
                                    'observation_$index', item.observation),
                              ))),
                      Expanded(
                        flex: 2,
                        child: Align(
                          alignment: Alignment.center,
                          child: InkWell(
                            onTap: () {
                              print("stockid$item.stockId");
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => updateImprestform(
                                    stockId: item.stockId,
                                    branchid: BranchController.text,
                                  ),

                                ),
                              );
                            },

                            child: buildValueIcon(
                                'imprest_$index',
                                item.imprest.toDouble()
                            ),
                          ),
                        ),
                      ),

                    ],
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
  Widget buildValueIcon1(String key, dynamic value) {
    bool isRevealed = revealedValues.contains(key);

    if (isRevealed) {
      return Text(
        value?.toString() ?? '',
        style: const TextStyle(color: Colors.black, fontSize: 11),
      );
    }

    // agar value numeric hai aur 0 hai to ❌ otherwise ✅
    bool isZero = false;
    if (value is num) {
      isZero = value == 0;
    } else if (value == null || value.toString().trim().isEmpty) {
      isZero = true;
    }

    IconData icon = isZero ? Icons.close : Icons.check;

    return InkWell(
      onTap: () {
        setState(() {
          revealedValues.add(key);
        });
      },
      child: Icon(icon, size: 16, color: Colors.green),
    );
  }

  Widget buildValueIcon(String key, double value) {
    bool isRevealed = revealedValues.contains(key);

    if (isRevealed) {
      return Text(
        value.toString(),
        style: const TextStyle(color: Colors.black, fontSize: 11),
      );
    }

    IconData icon =
    (value == 0) ? Icons.close : Icons.check;

    return InkWell(
      onTap: () {
        setState(() {
          revealedValues.add(key);
        });
      },
      child: Icon(icon, size: 16, color: Colors.green),
    );
  }

}