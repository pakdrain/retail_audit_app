import 'dart:convert';


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/controller/BranchController.dart';
import 'package:retail_audit_app/ui/StockTake/Imprest/Imprest.dart';
import '../../../constants/constants.dart';
import '../../../controller/CashSaleControllers.dart';
import '../../../controller/ProductControllers.dart';
import '../../../models/CashSalecalculationcontroller.dart';
import '../../../models/CashSalemodelget.dart';
import '../../../models/StocktakePostModel.dart';
import '../../../services/formater.dart';
import '../Report/ReportHome.dart';

class CashSale extends StatefulWidget {
  late StockTakePostModel? addedlist;
  String? startdate;
  String? enddate;
  String? branch_id;
  String? Store_id;
  String? Stock_id;
  CashSale(
      {this.addedlist,
      this.startdate,
      this.enddate,
      this.branch_id,
      this.Store_id,
        this.Stock_id,
      Key? key})
      : super(key: key);
  @override
  State<CashSale> createState() => _CashSaleState();
}

class _CashSaleState extends State<CashSale> {
  List<Items?> itemInputs = [];

  List<List<TextEditingController>> denominationControllersList = [];
  List<List<FocusNode>> denominationFocusNodesList = [];

  Getmodelcashsale? selectedProduct;

  void initializeControllersAndFocusNodes() {
    controllers =
        List.generate(denominations.length, (_) => TextEditingController());
    focusnode = List.generate(denominations.length, (_) => FocusNode());
  }

  final List<Map<String, String>> _bills = [];
  List<TextEditingController> controllers = [];
  List<FocusNode> focusnode = [];
  final List<Map<String, dynamic>> denominations = [
    {'denomination': 5000, 'count': ""},
    {'denomination': 1000, 'count': ""},
    {'denomination': 500, 'count': ""},
    {'denomination': 100, 'count': ""},
    {'denomination': 50, 'count': ""},
    {'denomination': 20, 'count': ''},
    {'denomination': 10, 'count': ''},
    {'denomination': 5, 'count': ''},
    {'denomination': 2, 'count': ''},
    {'denomination': 1, 'count': ''},
  ];
  int _sumUserEnteredCounts() {
    int total = 0;
    for (var controller in controllers) {
      int value = int.tryParse(controller.text) ?? 0;
      if (value > 0) {
        // Only sum non-zero, user-entered values
        total += value;
      }
    }
    return total;
  }
  double _calculateDifference(EntryModel entry) {
    try {
      double imprest = double.tryParse(entry.Imprest.text) ?? 0.0;
      double cashInHand = double.tryParse(entry.CashinHand.text) ?? 0.0;
      int billsTotal = entry.bills.fold(0, (sum, bill) {
        return sum + (int.tryParse(bill['amount'] ?? '0') ?? 0);
        });

      return imprest - cashInHand - billsTotal;
    } catch (e) {
      debugPrint('Error calculating difference: $e');
      return 0.0;
    }
  }
  // double _calculateDifference(EntryModel entry) {
  //   try {
  //     double imprest = double.tryParse(entry.Imprest.text) ?? 0.0;
  //     double cashInHand = double.tryParse(entry.CashinHand.text) ?? 0.0;
  //     int entrs=int.parse(entry.amountController.text);
  //     int billsTotal = _sumshortexcess(entrs);
  //
  //     return imprest - cashInHand - billsTotal;
  //   } catch (e) {
  //     debugPrint('Error calculating difference: $e');
  //     return 0.0;
  //   }
  // }
  int _calculateGrandTotal() {
    int total = 0;
    for (int i = 0; i < denominations.length; i++) {
      int count = int.tryParse(controllers[i].text) ?? 0;
      int denomination = denominations[i]['denomination'];
      total += count * denomination;
    }
    return total;
  }
  final ImprestNode1 = FocusNode();
  final CashinhandNode2 = FocusNode();
  final billNode3 = FocusNode();
  final ShortExcessNode1 = FocusNode();
  final descriptionNode2 = FocusNode();
  final amountNode3 = FocusNode();
  double totalAmount = 0.0;
  StockTakePostModel? stockTake;
  List<EntryModel> entryModels = [];


  @override
  void initState() {
    super.initState();
    print("Stock widget:::::${widget.Stock_id}");
    controllers.addAll(
      denominations.map((item) => TextEditingController(
          text: item['count'].toString().padLeft(2, ''))),
    );
    focusnode.addAll(
      List.generate(denominations.length, (index) => FocusNode()),
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CashSaleController>(context, listen: false);
      provider.getCashSale(
        branch_id: widget.branch_id.toString(),
        END_DATE: widget.enddate,
        START_DATE: widget.startdate,
      );
      provider.getMasterCashSale(stock_id: widget.Stock_id);
  });
  }
  int calculateTotalShortExcessFromEntries({
    required List<EntryModel> entryModels,
  }) {
    int total = 0;

    for (var entry in entryModels) {
      try {
        double cashinhand = double.tryParse(entry.CashinHand.text) ?? 0.0;
        double imprest = double.tryParse(entry.Imprest.text) ?? 0.0;
        int entrs=int.parse(entry.amountController.text);
        int billsTotal = _sumshortexcess(entrs); //
        double shortExcess = imprest - billsTotal - cashinhand;
        entry.shortExcessController.text = shortExcess.toStringAsFixed(1);

        total += shortExcess.round();
      } catch (e) {
        debugPrint('Error calculating short/excess: ${e.toString()}');
      }
    }
    return total;
  }
  // int calculateTotalShortExcessFromEntries({
  //   required List<EntryModel> entryModels,
  // }) {
  //   int total = 0;
  //
  //   for (var entry in entryModels) {
  //     try {
  //       double cashinhand = double.tryParse(entry.CashinHand.text) ?? 0.0;
  //       double imprest = double.tryParse(entry.Imprest.text) ?? 0.0;
  //       int billsTotal = _sumshortexcess();
  //
  //       double shortExcess = imprest - billsTotal - cashinhand;
  //       // double shortExcess =  imprest-cashinhand;
  //
  //       entry.shortExcessController.text = shortExcess.toStringAsFixed(2); // or 2 if you want decimals
  //       total !=int.tryParse( shortExcess.toString());
  //     } catch (e) {
  //       debugPrint('Error calculating short/excess: ${e.toString()}');
  //     }
  //   }
  //
  //   return total;
  // }
  // int _calculateshortexcess() {
  //   for (var entry in entryModels) {
  //     double imprest = double.tryParse(entry.Imprest.text) ?? 0.0;
  //     double cashinhand = double.tryParse(entry.CashinHand.text) ?? 0.0;
  //     int billsTotal = _sumshortexcess();
  //
  //     double totalAmount = imprest - (billsTotal - cashinhand);
  //     entry.shortExcessController.text = totalAmount.toStringAsFixed(2);
  //   }
  //   return totalAmount.toInt();
  // }
  int calculateTotalAmountFromEntries() {
    int total = 0;

    for (var entry in entryModels) {
      try {
        double amount = double.tryParse(entry.amountController.text) ?? 0.0;

        entry.shortExcessController.text =
        amount > 0 ? amount.toStringAsFixed(0) : '';

        if (entry.shortExcessController.text.isNotEmpty) {
          total += int.tryParse(entry.shortExcessController.text) ?? 0;
        }
      } catch (e) {
        debugPrint('Error in calculation: ${e.toString()}');
      }
    }

    return total;
  }

  void _updateCount(int index, String value) {
    setState(() {
      denominations[index]['count'] = int.tryParse(value) ?? 0;

    });
  }
  int _calculateTotal(int denomination, int index, String value) {
    controllers[index].text =
        value.padLeft(2, ''); // Update the controller's text

    int count = int.tryParse(value) ?? 0; // Convert value to int

    denominations[index]['count'] = count; // Update count
    return denomination * count; // Multiply denomination by count
  }

  int _sumshortexcess(entry) {
    int total = 0;
    // for (var bill in _bills) {
      int value = entry ?? 0;
      total += value; // ✅ Add, not subtract
    // }
    return total;
  }

  String fromDate = "";
  String toDate = "";
  void _showDenominationDialog(
      EntryModel entry, // 👈 Accept the EntryModel
      List<TextEditingController> controllers,
      index
      ) {
    if (controllers.isEmpty || focusnode.isEmpty) {
      debugPrint('Controllers or focus nodes are not initialized');
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Cash Denomination'),
              content: SingleChildScrollView(
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Table(
                    columnWidths: {
                      0: FlexColumnWidth(2.3),
                      1: FlexColumnWidth(1),
                      2: FlexColumnWidth(2),
                    },
                    defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                    children: [
                      TableRow(
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        children: const [
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Center(child: Text('Denomination')),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Center(child: Text('Count')),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 8.0),
                              child: Center(child: Text('Total')),
                            ),
                          ),
                        ],
                      ),
                      ...denominations.asMap().entries.map((entry) {
                        int index = entry.key;
                        var data = entry.value;

                        return TableRow(children: [
                          TableCell(
                            child: Padding(
                              padding:
                              const EdgeInsets.symmetric(vertical: 8.0),
                              child: Center(
                                  child: Text(ValueFormatter.formatPrice(
                                      data['denomination']))),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: TextFormField(
                                controller: controllers[index],
                                textAlign: TextAlign.center,
                                focusNode: focusnode[index],
                                textInputAction: index < focusnode.length - 1
                                    ? TextInputAction.next
                                    : TextInputAction.done,
                                onFieldSubmitted: (_) {
                                  if (index < focusnode.length - 1) {
                                    FocusScope.of(context)
                                        .requestFocus(focusnode[index + 1]);
                                  } else {
                                    FocusScope.of(context)
                                        .unfocus(); // Hide keyboard on last field
                                  }
                                },
                                keyboardType: TextInputType.phone,
                                onChanged: (value) {
                                  setState(() {
                                    _calculateTotal(
                                        denominations[index]['denomination'],
                                        index,
                                        value);
                                  });
                                },
                                decoration: const InputDecoration(
                                  contentPadding:
                                  EdgeInsets.symmetric(vertical: 4.0),
                                  border: OutlineInputBorder(),
                                  isDense: true,
                                ),
                              ),
                            ),
                          ),
                          TableCell(
                            child: Padding(
                              padding:
                              const EdgeInsets.symmetric(vertical: 8.0),
                              child: Center(
                                child: Text(
                                    ValueFormatter.formatPrice(_calculateTotal(
                                      denominations[index]['denomination'],
                                      index,
                                      controllers[index].text,
                                    ))),
                              ),
                            ),
                          ),
                        ]);
                      }).toList(),
                      TableRow(
                        decoration: BoxDecoration(color: Colors.grey[300]),
                        children: [
                          TableCell(
                            verticalAlignment:
                            TableCellVerticalAlignment.middle,
                            child: Center(
                              child: Text('Total'),
                            ),
                          ),
                          TableCell(
                            verticalAlignment:
                            TableCellVerticalAlignment.middle,
                            child: Center(
                              child: Text(ValueFormatter.formatPrice(
                                  _sumUserEnteredCounts())),
                            ),
                          ),
                          TableCell(
                            verticalAlignment:
                            TableCellVerticalAlignment.middle,
                            child: Center(
                              child: Text(ValueFormatter.formatPrice(
                                  _calculateGrandTotal())),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    // entry.CashinHand.text =
                    //     _calculateGrandTotal().toString();
                    // entry.CashinHand.text = _calculateGrandTotal().toString();
                    // Navigator.pop(context, _calculateGrandTotal());
                    int totalCashInHand = 0;
                    for (int i = 0; i < denominations.length; i++) {
                      int count = int.tryParse(controllers[i].text) ?? 0;
                      int denominationValue = denominations[i]['denomination'];
                      totalCashInHand += count * denominationValue;
                    }
                    // ✅ Update the CashinHand controller of the passed entry
                    entry.CashinHand.text = totalCashInHand.toString();
                    // ✅ Recalculate short/excess immediately after updating CashinHand
                    calculateTotalShortExcessFromEntries(entryModels: entryModels);
                    entry.shortExcessController.text =
                        _calculateDifference(entry).toStringAsFixed(0);
                    // ✅ Trigger a rebuild of the _showDialogInsert AlertDialog
                    if (context.mounted) {
                      (context as StatefulElement).markNeedsBuild();
                      entry.CashinHand.text= _calculateGrandTotal().toString();
                      entry.shortExcessController.text= calculateTotalShortExcessFromEntries(entryModels: entryModels).toString();
                      entry.shortExcessController.text =
                          _calculateDifference(entry).toStringAsFixed(0);
                      _showDialogInsert;
                     // controllers[index].text='';
                    }
                    Navigator.of(context).pop();
                  },
                  child: const Text('Close'),
                ),
              ],
            );
          },
        );
      },
    );
  }


  void _showDialogInsert(
      String cashsale,
      String customerName,
      int index,
      int customer_id,
       product,
      entry,
      int CashSale_id

      ) {
    entry.Imprest.text = cashsale; // or however you want to set it
    entry.customerNameController.text = customerName;

    entry.shortExcessController.addListener(() {
      calculateTotalShortExcessFromEntries(entryModels: entryModels).toString();
    });

    if (controllers.isEmpty || focusnode.isEmpty) {
      debugPrint('Controllers or focus nodes are not initialized');
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title:  Text('$customerName'),
              content: SingleChildScrollView(
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Container(
                    // height: 450,
                    // width: 280,
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: SingleChildScrollView(
                      child: StatefulBuilder(builder: (context, index) {
                        return Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            //CashSale
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                    flex: 4,
                                    child: _buildOutput2Column(
                                        label: 'Cash Sale')),
                                // Expanded(
                                //     flex: 1,
                                //     child: SizedBox()),
                                Expanded(
                                    flex: 5,
                                    child: _pertonpercentagerow(
                                        focusnode: ImprestNode1,
                                        nextFocusNode: CashinhandNode2,
                                        label: '',
                                        controller1: entry.Imprest,
                                        isread1: false,
                                        onChanged: (value) {
                                          setState(() {
                                            calculateTotalShortExcessFromEntries(entryModels: entryModels);
                                          });
                                        },
                                        keyboardtype: TextInputType.phone)),
                                SizedBox(width: 10),
                                SizedBox(width: 25),

                                // SizedBox(width: 50),
                                // Expanded(
                                //   flex: 2,
                                //   child: SizedBox(
                                //     // width: 200,
                                //   ),
                                // )
                              ],
                            ),
                            //cash in hand
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SizedBox(width: 10),

                                /// Correct structure here:
                                Expanded(
                                  flex: 4,
                                  child: _buildOutput2Column(label: 'Cash In Hand'),
                                ),

                                Expanded(flex: 1, child: SizedBox()),
                                Expanded(
                                  flex: 5,
                                  child: InkWell( // <--- Wrap with InkWell for tapping
                                    onTap: () async { // Make onTap async
                                      controllers = List.generate(
                                        denominations.length,
                                            (_) => TextEditingController(text: ''),
                                      );
                                       _showDenominationDialog(entry, controllers, index);

                                      // This setState is crucial to rebuild the AlertDialog's content
                                      // including the _pertonpercentagerow which will now display the updated controller1.text
                                      setState(() {
                                        calculateTotalShortExcessFromEntries(entryModels: entryModels);
                                        print("CashInHand updated to: ${entry.CashinHand.text}");
                                      });
                                    },
                                    child: AbsorbPointer( // <--- Use AbsorbPointer to prevent TextField from being directly edited
                                      absorbing: true, // This absorbs all pointer events, letting InkWell handle them
                                      child: _pertonpercentagerow(
                                        label: '',
                                        controller1: entry.CashinHand,
                                        focusnode: CashinhandNode2,
                                        nextFocusNode: billNode3,
                                        isread1: true, // Keep this as true for read-only behavior
                                        onChanged: (value) {
                                          // This onChanged is likely from the internal TextField of _pertonpercentagerow.
                                          // It might not be called if isread1 is true.
                                          // The setState after _showDenominationDialog is the main way to update.
                                          // However, if you want *any* change to the controller (even internal programmatically)
                                          // to trigger a rebuild, you'd add a listener to the controller itself.
                                          setState(() {
                                            calculateTotalShortExcessFromEntries(entryModels: entryModels);
                                          });
                                        },
                                        keyboardtype: TextInputType.phone,
                                      ),
                                    ),
                                  ),
                                ),
                                // Expanded(
                                //   flex: 5,
                                //   child: InkWell(
                                //     onTap: () async { // Make onTap async
                                //       controllers = List.generate(
                                //         denominations.length,
                                //             (_) => TextEditingController(text: ''),
                                //       );
                                //       // Await the denomination dialog to ensure it completes
                                //        _showDenominationDialog(entry, controllers, index);
                                //
                                //       // After the denomination dialog closes and updates entry.CashinHand.text,
                                //       // call setState for THIS StatefulBuilder to rebuild the AlertDialog content
                                //       setState(() {
                                //         // You might want to recalculate short/excess here if it depends on CashinHand
                                //         calculateTotalShortExcessFromEntries(entryModels: entryModels);
                                //         print("CashInHand updated to: ${entry.CashinHand.text}");
                                //       });
                                //     },
                                //     child: Container(
                                //         decoration: BoxDecoration(
                                //           border: Border.all(color: Colors.black,),
                                //         ),
                                //         child: Consumer(
                                //           builder: (child,ar,context) {
                                //             return Text(
                                //               textAlign: TextAlign.center,
                                //               // Make sure the text is centered for better appearance
                                //               "${entry.CashinHand.text}",
                                //               style: TextStyle(fontSize: 16.0), // Add some style for better visibility
                                //             );
                                //           }
                                //         )),
                                //   ),
                                // ),
                                // Expanded(
                                //   flex: 5,
                                //   child: InkWell(
                                //     onTap: (){
                                //       controllers = List.generate(
                                //         denominations.length,
                                //             (_) => TextEditingController(text: ''),
                                //       );
                                //       _showDenominationDialog(entry, controllers, index);
                                //     },
                                //     child: Container(
                                //         decoration: BoxDecoration(
                                //           border: Border.all(color: Colors.black,),
                                //         ),
                                //         child: Text(textAlign: TextAlign.center,"${entry.CashinHand.text}")),
                                //   ),
                                //   // _pertonpercentagerow(
                                //   //   label: '',
                                //   //   controller1: entry.CashinHand,
                                //   //   focusnode: CashinhandNode2,
                                //   //   nextFocusNode: billNode3,
                                //   //   isread1: true,
                                //   //
                                //   //   onChanged: (value) {
                                //   //     setState(() {
                                //   //       calculateTotalShortExcessFromEntries(entryModels: entryModels).toString();
                                //   //     });
                                //   //   },
                                //   //
                                //   //   keyboardtype: TextInputType.phone,
                                //   // ),
                                // ),

                                SizedBox(width: 10),
                                SizedBox(width: 25),
                              ],
                            ),


                            const SizedBox(height: 10),
                            ...entry.bills.asMap().entries.map((billEntry) {
                              final index = billEntry.key;
                              final bill = billEntry.value;

                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(width: 10),
                                    Expanded(
                                      flex: 4,
                                      child: _buildOutput2Column(
                                        label: bill['description'] ?? 'No description',
                                      ),
                                    ),
                                    SizedBox(width: 6),
                                    Expanded(
                                      flex: 5,
                                      child: Container(
                                        alignment: Alignment.center,
                                        padding: const EdgeInsets.symmetric(vertical: 4.0),
                                        decoration: BoxDecoration(
                                          border: Border.all(color: Colors.grey),
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        child: Text(
                                          ValueFormatter.formatPrice(
                                            double.tryParse(bill['amount']?.toString() ?? '0') ?? 0.0,
                                          ),
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(fontSize: 16.0),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 2),
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: InkWell(
                                        onTap: () {
                                          setState(() {
                                            entry.bills.removeAt(index);
                                            entry.shortExcessController.text =
                                                _calculateDifference(entry).toStringAsFixed(0);
                                          });
                                        },
                                        child: Icon(Icons.delete),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                            // ..._bills.asMap().entries.map((entry) {
                            //   final index = entry.key;
                            //   final bill = entry.value;
                            //   totalAmount = _bills.fold(0.0, (sum, bill) {
                            //     final double amount =
                            //         double.tryParse(bill['amount'].toString()) ??
                            //             0.0;
                            //     return sum + amount;
                            //   });
                            //
                            //   return Padding(
                            //     padding: const EdgeInsets.all(8.0),
                            //     child: Row(
                            //       mainAxisAlignment: MainAxisAlignment.center,
                            //       children: [
                            //         SizedBox(width: 10),
                            //
                            //         // Description column wrapped in InkWell
                            //         Expanded(
                            //           flex: 4,
                            //           child: _buildOutput2Column(
                            //             label: "${bill['description']}",
                            //           ),
                            //         ),
                            //
                            //         SizedBox(width: 6),
                            //
                            //         // Percentage row
                            //         Expanded(
                            //           flex: 5,
                            //           child: Container(
                            //             alignment: Alignment.center,
                            //             padding: const EdgeInsets.symmetric(
                            //                 vertical: 4.0),
                            //             decoration: BoxDecoration(
                            //               border: Border.all(color: Colors.grey),
                            //               borderRadius:
                            //               BorderRadius.circular(4.0),
                            //             ),
                            //             child: Text(
                            //               ValueFormatter.formatPrice(
                            //                 double.tryParse(
                            //                     "${bill['amount']}") ??
                            //                     0.0,
                            //               ),
                            //               textAlign: TextAlign.center,
                            //               style: const TextStyle(
                            //                 fontSize: 16.0,
                            //               ),
                            //             ),
                            //           ),
                            //         ),
                            //
                            //         SizedBox(width: 2),
                            //         SizedBox(
                            //           width: 24, // Adjust size as needed
                            //           height: 24, // Adjust size as needed
                            //           child: InkWell(
                            //             onTap: () {
                            //               setState(() {
                            //                 _bills.removeAt(index);
                            //                 // int entrs=entryModels;
                            //                 // _sumshortexcess();
                            //                 // entryModels.shortExcessController.text =
                            //                 //     _calculateDifference(entryModels).toStringAsFixed(0);
                            //                 calculateTotalShortExcessFromEntries(entryModels: entryModels);
                            //               });
                            //             },
                            //             child: Icon(Icons.delete),
                            //           ),
                            //         ),
                            //       ],
                            //     ),
                            //   );
                            // }),


                            SizedBox(
                              height: 176,
                            ),
                            Row(
                              children: [
                                SizedBox(
                                  width: 10,
                                ),
                                InkWell(
                                  onTap: () {

                                    showDialog(
                                      context: context,
                                      builder: (context) => Dialog(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                            BorderRadius.circular(22)),
                                        surfaceTintColor: ConstColors.white,
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: ConstColors.white,
                                            borderRadius:
                                            BorderRadius.circular(22),
                                          ),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                            children: [
                                              // Custom header with background color
                                              Container(
                                                padding: const EdgeInsets.all(12),
                                                decoration: BoxDecoration(
                                                  color: ConstColors.amber,
                                                  borderRadius:
                                                  const BorderRadius.only(
                                                    topLeft: Radius.circular(22),
                                                    topRight: Radius.circular(22),
                                                  ),
                                                ),
                                                child: const Text(
                                                  'Add Expense',
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 20,
                                                    color: Colors.black,
                                                    fontFamily: "assistant",
                                                  ),
                                                  textAlign: TextAlign.center,
                                                ),
                                              ),
                                              // Description row — no extra padding
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  Expanded(
                                                      flex: 2,
                                                      child: _buildOutput2Column(
                                                          label: 'Description')),
                                                  Expanded(
                                                      flex: 3,
                                                      child: _pertonpercentagerow(
                                                        label: "",
                                                        controller1:
                                                        entry.descriptionController,
                                                        isread1: false,
                                                        keyboardtype:
                                                        TextInputType.text,
                                                      )),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                ],
                                              ),
                                              // Amount row — no extra padding
                                              Row(
                                                children: [
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                  Expanded(
                                                      flex: 2,
                                                      child: _buildOutput2Column(
                                                          label: 'Amount')),
                                                  Expanded(
                                                      flex: 3,
                                                      child: _pertonpercentagerow(
                                                          label: "",
                                                          controller1:
                                                          entry.amountController,
                                                          isread1: false,
                                                          onChanged: (value) {
                                                            setState(() {
                                                              calculateTotalShortExcessFromEntries(entryModels: entry);
                                                            });
                                                          },
                                                          keyboardtype:
                                                          TextInputType
                                                              .phone)),
                                                  SizedBox(
                                                    width: 10,
                                                  ),
                                                ],
                                              ),
                                              // Action buttons — centered and aligned
                                              SizedBox(
                                                height: 30,
                                              ),
                                              Row(
                                                mainAxisAlignment:
                                                MainAxisAlignment.center,
                                                children: [
                                                  Container(
                                                    height: 45,
                                                    child: Padding(
                                                      padding:
                                                      const EdgeInsets.all(
                                                          8.0),
                                                      child: ElevatedButton(
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor:
                                                          ConstColors.amber,
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                  10)),
                                                          padding:
                                                          const EdgeInsets
                                                              .symmetric(
                                                              horizontal: 40,
                                                              vertical: 3),
                                                        ),
                                                        // onPressed: () {
                                                        //   setState(() {
                                                        //     entry.bills.add({
                                                        //       'description': entry.descriptionController.text,
                                                        //       'amount': entry.amountController.text,
                                                        //     });
                                                        //     entry.shortExcessController.text =
                                                        //         _calculateDifference(entry).toStringAsFixed(0);
                                                        //     entry.descriptionController.clear();
                                                        //     entry.amountController.clear();
                                                        //   });
                                                        //   Navigator.pop(context);
                                                        // },
                                                        onPressed: () {
                                                          if (entry.descriptionController.text.isEmpty) {
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                              SnackBar(content: Text('Please enter a description')),
                                                            );
                                                            return;
                                                          }

                                                          if (entry.amountController.text.isEmpty ||
                                                              double.tryParse(entry.amountController.text) == null) {
                                                            ScaffoldMessenger.of(context).showSnackBar(
                                                              SnackBar(content: Text('Please enter a valid amount')),
                                                            );
                                                            return;
                                                          }

                                                          setState(() {
                                                            entry.bills.add({
                                                              'description': entry.descriptionController.text,
                                                              'amount': entry.amountController.text,
                                                            });

                                                            // Update the short/excess calculation
                                                            entry.shortExcessController.text =
                                                                _calculateDifference(entry).toStringAsFixed(0);

                                                            // Clear the controllers
                                                            entry.descriptionController.clear();
                                                            entry.amountController.clear();
                                                          });

                                                          Navigator.pop(context);
                                                        },
                                                        // onPressed: () {
                                                        //   setState(() {
                                                        //     entry.bills.add({
                                                        //       'description':
                                                        //       entry.descriptionController
                                                        //           .text,
                                                        //       'amount':
                                                        //       entry.amountController
                                                        //           .text,
                                                        //     });
                                                        //      calculateTotalShortExcessFromEntries(entryModels: entryModels);
                                                        //     // Clear the controllers after adding
                                                        //     entry.descriptionController
                                                        //         .clear();
                                                        //     entry.amountController
                                                        //         .clear();
                                                        //   });
                                                        //   Navigator.pop(context);
                                                        // },
                                                        child: const Text(
                                                          'Add',
                                                          style: TextStyle(
                                                              fontSize: 12,
                                                              fontWeight:
                                                              FontWeight.w700,
                                                              color: ConstColors
                                                                  .black,
                                                              fontFamily:
                                                              'Assistant'),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 10),
                                                  // Spacing between buttons
                                                  TextButton(
                                                    onPressed: () =>
                                                        Navigator.pop(context),
                                                    child: const Text("Cancel"),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    "Add/Less",
                                    style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        color: ConstColors.black,
                                        fontFamily: 'Assistant'),
                                  ),
                                ),
                              ],
                            ),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                    flex: 3,
                                    child: _buildOutput3Column(
                                        label: 'Short/Excess')),
                                // Expanded(
                                //     flex: 1,
                                //     child: SizedBox()),
                                SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  flex: 5,
                                  child: AbsorbPointer( // Makes the TextField non-interactive
                                    child: TextField(
                                      controller: entry.shortExcessController,
                                      readOnly: true, // Ensures the user cannot edit the text
                                      textAlign: TextAlign.center,
                                      decoration: InputDecoration(
                                        contentPadding: const EdgeInsets.symmetric(vertical: 4.0),
                                        border: OutlineInputBorder(
                                          borderSide: BorderSide(color: Colors.grey),
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        disabledBorder: OutlineInputBorder( // Style for when readOnly is true
                                          borderSide: BorderSide(color: Colors.grey),
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        enabledBorder: OutlineInputBorder( // Style for when not focused
                                          borderSide: BorderSide(color: Colors.grey),
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                        focusedBorder: OutlineInputBorder( // Style when focused (though it won't be)
                                          borderSide: BorderSide(color: Colors.grey),
                                          borderRadius: BorderRadius.circular(4.0),
                                        ),
                                      ),
                                      style: const TextStyle(
                                        fontSize: 16.0,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 25,
                                ),
                              ],
                            ),
                            // SizedBox(height: 8,),
                          ],
                        );
                      }),
                    ),
                  ),
                ),
              ),
              actions: [
                StatefulBuilder(builder: (context, stf) {
                  return TextButton(
                    onPressed: () {
                      // entry.CashinHand.text =
                      //     _calculateGrandTotal().toString();
                      // Inside the onPressed of the "Close" button in _showDialogInsert():
                      // final newItem = Items( // Assuming 'Items' is the class of your product
                      //   // ... other properties
                      //   Imprest: entry..text, // Store the calculated Cash In Hand
                      //   // ...
                      // );
                      //
                      // if (index < itemInputs.length) {
                      //   itemInputs[index] = newItem; // Update your itemInputs list
                      //   // You might also need to update your productcontreoller.list here
                      //   if (index < productcontreoller.list.length) {
                      //     productcontreoller.list[index].finalCashInHand = Cashinhandcontroller.text;
                      //     // Notify listeners if your productcontreoller is a ChangeNotifier
                      //     productcontreoller.notifyListeners();
                      //   }
                      // } else {
                      //   itemInputs.add(newItem);
                      //   // Similarly, add to productcontreoller.list and notify listeners
                      // }

                      stf(() {
                        final newItem = Items(
                          Cash_balance: cashsale,
                          Customer_name: customerName,
                          Imprest: entry.CashinHand.text,
                          Difference: entry.shortExcessController.text,
                          Customer_id: customer_id,
                         Stock_id:product,
                          sTOCKDETAILID: Items().sTOCKDETAILID,
                          CashSale_id: CashSale_id

                        );

                        // ✅ Use index to REPLACE instead of adding duplicate
                        if (index < itemInputs.length) {
                          itemInputs[index] = newItem;
                          print("Item updated at index $index");
                        } else {
                          itemInputs
                              .add(newItem); // fallback if index doesn't exist
                          print(
                              "Item added at new index ${itemInputs.length - 1}");
                        }

                        print("Total items now: ${itemInputs.length}");
                        Navigator.pop(context);
                      });
                    },
                    child: const Text('Close'),
                  );
                }),
              ],
            );
          },
        );
      },
    );
  }
  // void initializeEntryModels(List<Getmodelcashsale> list) {
  //   entryModels = List.generate(
  //     list.length,
  //         (_) => EntryModel(
  //       shortExcessController: TextEditingController(),
  //       descriptionController: TextEditingController(),
  //       amountController: TextEditingController(),
  //       customerNameController: TextEditingController(), CashinHand:  TextEditingController(), Imprest: TextEditingController(),
  //     ),
  //   );
  // }
// Replace initializeEntryModels with a more robust solution
  void _ensureEntryModels(List<Getmodelcashsale> products) {
    if (entryModels.length > products.length) {
      // Dispose extra controllers
      // for (int i = products.length; i < entryModels.length; i++) {
      //   entryModels[i].dispose();
      // }
      // entryModels.removeRange(products.length, entryModels.length);
    } else if (entryModels.length < products.length) {
      // Add new controllers
      for (int i = entryModels.length; i < products.length; i++) {
        entryModels.add(EntryModel(
          shortExcessController: TextEditingController(),
          descriptionController: TextEditingController(),
          amountController: TextEditingController(),
          customerNameController: TextEditingController(),
          CashinHand: TextEditingController(),
          Imprest: TextEditingController(),
        ));
      }
    }
  }
  @override
  void dispose() {
    for (var item in entryModels) {
      item.CashinHand.dispose();
      item.Imprest.dispose();
      item.amountController.dispose();
      item.shortExcessController.dispose();
      item.descriptionController.dispose();
      item.descriptionController.dispose();
    }
    for (final c in controllers) {
      c.dispose();
    }
    for (final f in focusnode) {
      f.dispose();
    }


    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
          "Cash Sale",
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
            child: Column(
              // crossAxisAlignment: CrossAxisAlignment.start,
              // mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,

              children: [
                // SizedBox(height: 40,),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Container(
                      height: 35,
                      width: size.width * 0.9,
                      // padding:const EdgeInsets.all(8.0),
                      decoration: BoxDecoration(
                        color: ConstColors.amber,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          "Cash Sale",
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 20,
                              fontFamily: 'Assistant-VariableFont_wght.ttf'),
                        ),
                      )),
                ),
                SizedBox(
                  height: 45,
                ),
                Container(
                  color: ConstColors.amber,
                  padding: const EdgeInsets.symmetric(vertical: 8.0),
                  child: Row(
                    // mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      SizedBox(
                        width: 5,
                      ),
                      Text('Customer Name',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Assistant-VariableFont_wght.ttf')),
                      SizedBox(
                        width: 15,
                      ),
                      Text('Balance',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Assistant-VariableFont_wght.ttf')),
                      SizedBox(
                        width: 35,
                      ),
                      Center(
                        child: Text('Cash In Hand',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Assistant-VariableFont_wght.ttf')),
                      ),
                      SizedBox(width: 20),
                      Center(
                        child: Text('Diff.',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontFamily: 'Assistant-VariableFont_wght.ttf')),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 430,
                  child: Consumer<CashSaleController>(
                      builder: (context, productcontreoller, child) {
                        final isPrimaryData = widget.branch_id != null && widget.branch_id!.trim().isNotEmpty &&
                            widget.startdate != null && widget.startdate!.trim().isNotEmpty &&
                            widget.enddate != null && widget.enddate!.trim().isNotEmpty;
                        final displayList = isPrimaryData
                            ? productcontreoller.list
                            : productcontreoller.CashSalelist;

                        if (entryModels.length != displayList.length) {
                          _ensureEntryModels(displayList);
                        }

                    //     if (productcontreoller.isLoading) {
                    //   return Center(
                    //     child: CircularProgressIndicator(
                    //       color: ConstColors.blueColors,
                    //     ),
                    //   );
                    // }
                        final productsToShow = productcontreoller.list.isNotEmpty
                            ? productcontreoller.list
                            : productcontreoller.CashSalelist;
                        final isLoading = productcontreoller.isLoading;
                        // final productsToShow = productController.products.isNotEmpty
                        //     ? productController.products
                        //     : productController.products1;

// Show loader if still loading or if no data yet
                        if (isLoading || productsToShow.isEmpty) {
                          return const Center(
                            child: SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(),
                            ),
                          );
                        }

                    return ListView.builder(
                      itemCount: displayList.length,
                      shrinkWrap: true,
                      itemBuilder: (context, index) {
                        final product = displayList[index];
                        final entry = entryModels[index]; // Get EntryModel for this index
                        final String cashinhand = entry.CashinHand.text.isNotEmpty
                            ? entry.CashinHand.text
                            : (product.imprest?.toString() ?? '0'); // Fallback to '0' if product.imprest is also null
                         //entry.shortExcessController.text=product.difference!.toString();
                        // final String difference = entry.shortExcessController.text.isNotEmpty
                        //     ? entry.shortExcessController.text
                        //     : (product.difference?.toString() ?? '0'); // Fallback to '0' if product.difference is also null

                        // final difference = _calculateDifference(entry).toStringAsFixed(0);
                        // entry.shortExcessController.text = difference;
                        final String difference = entry.shortExcessController.text.isNotEmpty
                            ? entry.shortExcessController.text
                            : (product.difference?.toString() ?? '0');
                        final balance = product.cashBalance?.toString() ?? '0'; // Balance is likely always from product

                        // final balance = product.cashBalance?.toString() ?? '';
                        // final cashinhand = product.imprest?.toString() ?? entry.CashinHand.text;
                        //
                        // // Calculate difference using entry's CashinHand controller
                        // final difference = product.difference?.toString() ?? entry.shortExcessController.text;

                        return InkWell(
                          onTap: () {
                           // entryModels.clear();
                           //  setState(() {
                              selectedProduct = product;
                              final cashSaleId = product.cashSaleId ?? 0; // ✅ prevent null
                            // });
                            _showDialogInsert(
                              balance,
                              product.customerName.toString(),
                              index,
                              product.customerId!,
                              product.stockId,
                              entry,
                              cashSaleId
                            );
                          },
                          child: Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                children: [
                                  Expanded(
                                    flex: 2,
                                    child: Padding(
                                      padding: const EdgeInsets.only(left: 10),
                                      child: Text(
                                        product.customerName.toString(),
                                        softWrap: true,
                                        textAlign: TextAlign.start,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                            fontSize: 9, color: ConstColors.white),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 30),
                                  verticalDivider(),
                                  Expanded(
                                    flex: 2,
                                    child: Center(
                                      child: Text(
                                        balance,
                                        style: const TextStyle(
                                            fontSize: 9, color: ConstColors.white),
                                      ),
                                    ),
                                  ),
                                  verticalDivider(),
                                  Expanded(
                                    flex: 2,
                                    child: Center(
                                      child: Text(
                                        cashinhand,
                                        style: const TextStyle(
                                            fontSize: 9, color: ConstColors.white),
                                      ),
                                    ),
                                  ),
                                  verticalDivider(),
                                  Expanded(
                                    flex: 2,
                                    child: Center(
                                      child: Text(
                                        difference??product.difference.toString(),
                                        style: const TextStyle(
                                            fontSize: 9, color: ConstColors.white),
                                      ),
                                    ),
                                  ),
                                  verticalDivider(),
                                ],
                              ),
                              Divider(
                                thickness: 1,
                                color: Colors.grey,
                              )
                            ],
                          ),
                        );
                      },
                    );
                  }),
                ),
                // SizedBox(
                //   height: 20,
                // ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    //submit &Update
//                     Consumer<CashSaleController>(
//                         builder: (context, stf, child) {
//
//                           // bool isUpdate = stf.list.isNotEmpty;
//                           print(":::::${stf.list.length}");
//
//                           // print("Rendering ${isUpdate ? "Update" : "Submit"} Button");
//                             return
//                               stf.list.length == 0 ?
//                               Container(
//                               height: 45,
//                               child: Padding(
//                                 padding: const EdgeInsets.all(8.0),
//                                 child: ElevatedButton(
//                                   style: ElevatedButton.styleFrom(
//                                     backgroundColor: ConstColors.amber,
//                                     shape: RoundedRectangleBorder(
//                                         borderRadius: BorderRadius.circular(10)),
//                                     padding: const EdgeInsets.symmetric(
//                                       horizontal: 30,
//                                     ),
//                                   ),
//                                   onPressed: () {
//                                     try {
//                                       final List<Items> finalItems = [];
//                                       final Set<String> seenCustomerIds = {};
//
//                                       for (var input in itemInputs) {
//                                         final customerIdStr =
//                                         input!.Customer_id.toString();
//
//                                         if (!seenCustomerIds
//                                             .contains(customerIdStr)) {
//                                           seenCustomerIds.add(customerIdStr);
//
//                                           finalItems.add(Items(
//                                               oPERATION: "KU",
//                                               Customer_id: input.Customer_id,
//                                               Customer_name: input.Customer_name,
//                                               Cash_balance: input.Cash_balance,
//                                               Difference: input.dIFFERENCESTOCK.toString(),
//                                               Imprest: input.Imprest,
//                                             Stock_id: int.parse(widget.Stock_id.toString()),
//                                              CashSale_id: input.CashSale_id,
//                                             weightinKgs: input.weightinKgs,
//                                             sTOCKDETAILID: input.sTOCKDETAILID,
//                                             cLOSINGBALANCE: int.parse(input.Cash_balance.toString()
//
//
//
//                                             // : input.quantity,
//                                             // ... any other properties8
//                                           )));
//                                         }
//                                         seenCustomerIds.add(customerIdStr);
//                                       }
//
//                                       print(
//                                           "Total Items To be pass::: ${finalItems.length}");
//
//
// // Now pass these to your model
//                                       stockTake = StockTakePostModel(
//                                         masterOperation: 0,
//                                         //Stoke_id: stf.CashSalelist.first.stockId.toString(),
//                                         items: finalItems
//                                       );
//
//
//                                       print(
//                                           "to check the body${stockTake?.toJson()}");
//                                       ProductsController()
//                                           .postStockTake1(stockTake!, context);
//                                     } catch (e) {
//                                       debugPrint("Navigation error: ${e.toString()}");
//                                       ScaffoldMessenger.of(context).showSnackBar(
//                                         SnackBar(
//                                             content: Text(
//                                                 "Something went wrong: ${e.toString()}")),
//                                       );
//                                     }
//                                   },
//                                   child: const Text('Update',
//                                       style: TextStyle(color: Colors.black)),
//                                 ),
//                               ),
//                             ):Container(
//                                 height: 45,
//                                 child: Padding(
//                                   padding: const EdgeInsets.all(8.0),
//                                   child: ElevatedButton(
//                                     style: ElevatedButton.styleFrom(
//                                       backgroundColor: ConstColors.amber,
//                                       shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(10)),
//                                       padding: const EdgeInsets.symmetric(
//                                         horizontal: 30,
//                                       ),
//                                     ),
//                                     onPressed: () async {
//                                       // Moved the entire logic inside a comprehensive try-catch block
//                                       try {
//                                         final productsController = Provider.of<CashSaleController>(context, listen: false);
//                                         List<Items> itemsList = [];
//                                         Set<int?> processedCustomerIds = {};
//
//                                         // Step 1: Add items from inputitems (user-entered data)
//                                         print("--- Step 1: Processing itemInputs ---");
//                                         for (var entry in itemInputs) {
//                                           try {
//                                             final customerId = int.tryParse(entry!.Customer_id.toString());
//                                             itemsList.add(
//                                               Items(
//                                                 Stock_id: int.tryParse(widget.Stock_id.toString()),
//                                                 oPERATION: "K",
//                                                 Customer_id: customerId,
//                                                 Customer_name: entry.Customer_name,
//                                                 Cash_balance: entry.Cash_balance,
//                                                 Difference: entry.Difference.toString(), // Retains user's input for Difference
//                                                 Imprest: entry.Imprest, // Retains user's input for Imprest
//                                                 weightinKgs: entry.weightinKgs,
//
//                                               ),
//                                             );
//                                             // Add the customer ID to the set to mark it as processed from input
//                                             if (customerId != null) { // Only add non-null IDs to the set
//                                               processedCustomerIds.add(customerId);
//                                               print("Added from itemInputs: Customer ID ${customerId}, Difference: ${entry.Difference}, Imprest: ${entry.Imprest}");
//                                             } else {
//                                               print("Skipped adding null Customer ID from itemInputs.");
//                                             }
//                                           } catch (e) {
//                                             print("Error processing input item: $e");
//                                           }
//                                         }
//
//                                         print("Processed customer IDs from itemInputs: $processedCustomerIds");
//                                         print("Number of items initially added from itemInputs: ${itemsList.length}");
//
//                                         // Step 2: Add remaining products from controller (default data for unselected customers)
//                                         print("\n--- Step 2: Processing productsController.list ---");
//                                         print("Total items in productsController.list: ${productsController.list.length}"); // Debug print
//
//                                         for (var entry in productsController.list) {
//                                           print("Checking customerId: ${entry.customerId} (from productsController.list)");
//                                           // Check if this customer ID has already been added from itemInputs
//                                           if (!processedCustomerIds.contains(entry.customerId)) {
//                                             print("Adding additional customerId from productsController.list: ${entry.customerId} (NOT already processed)"); // Debug print
//                                             itemsList.add(
//                                               Items(
//                                                 Stock_id: int.tryParse(widget.Stock_id.toString()),
//                                                 oPERATION: "K",
//                                                 Customer_id: entry.customerId,
//                                                 Customer_name: entry.customerName,
//                                                 Cash_balance: entry.cashBalance,
//                                                 Difference: "0", // Default to "0" for customers not from user input
//                                                 Imprest: "0",   // Default to "0" for customers not from user input
//                                               ),
//                                             );
//                                             // Add this customer ID to the set as well, so it's not re-added
//                                             if (entry.customerId != null) { // Only add non-null IDs to the set
//                                               processedCustomerIds.add(entry.customerId);
//                                             }
//                                           } else {
//                                             print("Skipping customerId: ${entry.customerId} (already processed from itemInputs)"); // Debug print
//                                           }
//                                         }
//
//                                         print("\n--- Final Summary ---");
//                                         print("Final itemsList to send: ${jsonEncode(itemsList.map((e) => e.toJson()).toList())}");
//                                         print("Total unique items in final itemsList: ${itemsList.length}");
//                                         print("Total customers in productsController.list (for reference): ${productsController.list.length}");
//
//                                         // Build model and send
//                                         stockTake = StockTakePostModel(
//                                           masterOperation: 0,
//                                           items: itemsList,
//                                         );
//                                         print("Final payload: ${jsonEncode(stockTake?.toJson())}");
//
//                                         int? success = await ProductsController().postStockTake(stockTake!, context);
//                                         print("API call success status: $success");
//
//                                         // Check if status code is null (indicating success based on your previous code)
//                                         if (success == null) {
//                                           Navigator.push(
//                                             context,
//                                             MaterialPageRoute(builder: (context) => ReportHomeScreen()),
//                                           );
//                                         } else {
//                                           // Handle API call failure if success is not null
//                                           ScaffoldMessenger.of(context).showSnackBar(
//                                             SnackBar(content: Text("API call failed with status: $success")),
//                                           );
//                                         }
//                                       } catch (e) {
//                                         debugPrint("An error occurred in onPressed: ${e.toString()}");
//                                         ScaffoldMessenger.of(context).showSnackBar(
//                                           SnackBar(content: Text("Something went wrong: ${e.toString()}")),
//                                         );
//                                       }
//                                     },
//                                     child: const Text('Submit',
//                                         style: TextStyle(color: Colors.black)),
//                                   ),
//                                 ),
//                               );
//                     }),
                    Consumer<CashSaleController>(
                      builder: (context, stf, child) {
                        print("Current list length: ${stf.list.length}");

                        return stf.list.isEmpty
                            ? _buildUpdateButton(context, stf)
                            : _buildSubmitButton(context, stf);
                      },
                    ),
                    //Go TO IMprest
                    Container(
                      height: 45,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: ConstColors.amber,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                            ),
                          ),
                          onPressed: () async {
                            final productsController = Provider.of<CashSaleController>(context, listen: false);
                            List<Items> itemsList = [];
                            Set<int?> processedCustomerIds = {};

                            // Step 1: Add items from inputitems (user-entered data)
                            print("--- Step 1: Processing itemInputs ---");
                            for (var entry in itemInputs) {
                              try {
                                final customerId = int.tryParse(entry!.Customer_id.toString());
                                itemsList.add(
                                  Items(
                                    Stock_id: int.tryParse(widget.Stock_id.toString()),
                                    oPERATION: "K",
                                    Customer_id: customerId,
                                    Customer_name: entry.Customer_name,
                                    Cash_balance: entry.Cash_balance,
                                    Difference: entry.Difference, // Retains user's input for Difference
                                    Imprest: entry.Imprest,     // Retains user's input for Imprest
                                  ),
                                );
                                // Add the customer ID to the set to mark it as processed from input
                                if (customerId != null) { // Only add non-null IDs to the set
                                  processedCustomerIds.add(customerId);
                                  print("Added from itemInputs: Customer ID ${customerId}, Difference: ${entry.Difference}, Imprest: ${entry.Imprest}");
                                } else {
                                  print("Skipped adding null Customer ID from itemInputs.");
                                }
                              } catch (e) {
                                print("Error processing input item: $e");
                              }
                            }

                            print("Processed customer IDs from itemInputs: $processedCustomerIds");
                            print("Number of items initially added from itemInputs: ${itemsList.length}");

                            // Step 2: Add remaining products from controller (default data for unselected customers)
                            print("\n--- Step 2: Processing productsController.list ---");
                            print("Total items in productsController.list: ${productsController.list.length}"); // Debug print

                            for (var entry in productsController.list) {
                              print("Checking customerId: ${entry.customerId} (from productsController.list)");
                              // Check if this customer ID has already been added from itemInputs
                              if (!processedCustomerIds.contains(entry.customerId)) {
                                print("Adding additional customerId from productsController.list: ${entry.customerId} (NOT already processed)"); // Debug print
                                itemsList.add(
                                  Items(
                                    Stock_id: int.tryParse(widget.Stock_id.toString()),
                                    oPERATION: "K",
                                    Customer_id: entry.customerId,
                                    Customer_name: entry.customerName,
                                    Cash_balance: entry.cashBalance,
                                    Difference: "0", // Default to "0" for customers not from user input
                                    Imprest: "0",   // Default to "0" for customers not from user input
                                  ),
                                );
                                // Add this customer ID to the set as well, so it's not re-added
                                if (entry.customerId != null) { // Only add non-null IDs to the set
                                  processedCustomerIds.add(entry.customerId);
                                }
                              } else {
                                print("Skipping customerId: ${entry.customerId} (already processed from itemInputs)"); // Debug print
                              }
                            }

                            print("\n--- Final Summary ---");
                            print("Final itemsList to send: ${jsonEncode(itemsList.map((e) => e.toJson()).toList())}");
                            print("Total unique items in final itemsList: ${itemsList.length}");
                            print("Total customers in productsController.list (for reference): ${productsController.list.length}");

                            // Build model and send
                            stockTake = StockTakePostModel(
                              masterOperation: 0,
                              items: itemsList,
                            );
                            print("Final payload: ${jsonEncode(stockTake?.toJson())}");

// Await the async call to ensure it completes
                            int? response = await ProductsController().postStockTake(stockTake!, context);

// Navigate after successful post
                            if(response==null){
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ImprestScreen(
                                    addedlist: stockTake!,
                                    branch_id: widget.branch_id,
                                    sdate: widget.startdate,
                                    edate: widget.enddate,
                                    Stock_id: widget.Stock_id.toString(),
                                  ),
                                ),
                              );
                            }

                            print("Final StockTake model: ${stockTake?.toJson()}");

                          },
                          child: const Text('Go to Imprest',
                              style: TextStyle(color: Colors.black)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildOutput2Column({
    required String label,
    // required TextEditingController controller1,
    // required bool isread1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label Text
        SizedBox(
          height: 12,
        ),
        Text(
          label,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: ConstColors.black,
              fontFamily: 'Assistant'),
          textAlign: TextAlign.start,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _buildOutput3Column({
    required String label,
    // required TextEditingController controller1,
    // required bool isread1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Label Text
        // SizedBox(height: 12,),
        Text(
          label,
          style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: ConstColors.black,
              fontFamily: 'Assistant'),
          textAlign: TextAlign.start,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  Widget _pertonpercentagerow({
    required String label,
    required TextEditingController controller1,
    required bool isread1,
    TextInputType? keyboardtype,
    FocusNode? focusnode, // Fixed: lowercase type
    FocusNode? nextFocusNode, // Added to move to the next field
    ValueChanged<String>? onChanged,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 12,
          child: Column(
            children: [
              Text(
                label,
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 5),
                child: Container(
                  height: 30,
                  // Explicit height for consistent alignment
                  width: 200,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: TextFormField(
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                    controller: controller1,
                    readOnly: isread1,
                    maxLines: 1,
                    focusNode: focusnode,
                    onChanged: onChanged,
                    textInputAction: nextFocusNode != null
                        ? TextInputAction.next
                        : TextInputAction.done,
                    keyboardType: keyboardtype ?? TextInputType.number,
                    onFieldSubmitted: (_) {
                      if (nextFocusNode != null) {
                        FocusScope.of(context).requestFocus(nextFocusNode);
                      } else {
                        FocusScope.of(context)
                            .unfocus(); // Hide keyboard if no next field
                      }
                    },
                    decoration: const InputDecoration(
                      contentPadding: EdgeInsets.only(top: 14),
                      border: OutlineInputBorder(
                        borderSide: BorderSide(color: Colors.black, width: 2.0),
                      ),
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      floatingLabelAlignment: FloatingLabelAlignment.center,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
  Widget _buildUpdateButton(BuildContext context, CashSaleController stf) {
    return Container(
      height: 45,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: _buttonStyle(),
          onPressed: () {
            _handleUpdate(context);
          },
          child: const Text('Update', style: TextStyle(color: Colors.black)),
        ),
      ),
    );
  }

  void _handleUpdate(BuildContext context) {
    try {
      final Set<String> seenCustomerIds = {};
      final List<Items> finalItems = [];

      for (var input in itemInputs) {
        if (input == null) continue;

        final customerIdStr = input.Customer_id.toString();
        if (seenCustomerIds.contains(customerIdStr)) continue;

        seenCustomerIds.add(customerIdStr);

        finalItems.add(
            Items(
            oPERATION: "KU",
            Customer_id: input.Customer_id,
            Customer_name: input.Customer_name,
            Cash_balance: input.Cash_balance,
            Difference: input.Difference.toString(),
            Imprest: input.Imprest,
            Stock_id: int.parse(widget.Stock_id.toString()),
            CashSale_id: input.CashSale_id,
            weightinKgs: input.weightinKgs,
            sTOCKDETAILID: input.sTOCKDETAILID,
            cLOSINGBALANCE: double.tryParse(input.Cash_balance.toString())?.round() ?? 0,
          dIFFERENCESTOCK:  double.tryParse(input.Difference.toString())?.round() ?? 0,
        )
        );
      }

      stockTake = StockTakePostModel(
          masterOperation: 0,
          items: finalItems
      );

      ProductsController().postStockTake1(stockTake!, context);
    } catch (e) {
      _showError(context, e);
    }
  }
  Widget _buildSubmitButton(BuildContext context, CashSaleController stf) {
    return Container(
      height: 45,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ElevatedButton(
          style: _buttonStyle(),
          onPressed: () async {
            await _handleSubmit(context);
          },
          child: const Text('Submit', style: TextStyle(color: Colors.black)),
        ),
      ),
    );
  }

  Future<void> _handleSubmit(BuildContext context) async {
    try {
      final productsController = Provider.of<CashSaleController>(context, listen: false);
      final List<Items> itemsList = [];
      final Set<int> processedCustomerIds = {};

      // Process only from itemInputs - don't mix with controller list
      for (var entry in itemInputs) {
        if (entry == null) continue;

        final customerId = int.tryParse(entry.Customer_id.toString());
        if (customerId == null || processedCustomerIds.contains(customerId)) continue;

        processedCustomerIds.add(customerId);

        itemsList.add(
            Items(
          Stock_id: int.tryParse(widget.Stock_id.toString()),
          oPERATION: "K",
          Customer_id: customerId,
          Customer_name: entry.Customer_name,
          Cash_balance: entry.Cash_balance,
          Difference: entry.Difference.toString(),
          Imprest: entry.Imprest,
          weightinKgs: entry.weightinKgs,
        )
        );
      }

      stockTake = StockTakePostModel(
        masterOperation: 0,
        items: itemsList,
      );

      final success = await ProductsController().postStockTake(stockTake!, context);
      if (success == null) {
        Navigator.push(context, MaterialPageRoute(builder: (_) => ReportHomeScreen()));
      } else {
        _showError(context, "API call failed with status: $success");
      }
    } catch (e) {
      _showError(context, e);
    }
  }
  ButtonStyle _buttonStyle() {
    return ElevatedButton.styleFrom(
      backgroundColor: ConstColors.amber,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      padding: const EdgeInsets.symmetric(horizontal: 30),
    );
  }

  void _showError(BuildContext context, dynamic error) {
    debugPrint("Error: $error");
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Something went wrong: ${error.toString()}")),
    );
  }
  Widget verticalDivider() {
    return Container(
      width: 1,
      height: 30, // Adjust based on row height
      color: Colors.grey,
    );
  }
}
