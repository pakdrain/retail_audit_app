import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../../../repository/cashform/cashform.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';
import '../../imprest/pages/imprest.dart';
import '../widget/dialogbox1.dart';

class Updatecashstock extends StatefulWidget {
  final dynamic stockId;
  final dynamic branchid;
  final String? storeId;
  final String? fromdate;
  final String? todate;
  const Updatecashstock({super.key, this.stockId, this.branchid, this.storeId, this.fromdate, this.todate});
  @override
  State<Updatecashstock> createState() => _UpdatecashstockState();
}
class _UpdatecashstockState extends State<Updatecashstock> {
  bool isLoading = false;
  List<Map<String, dynamic>> stockData = [];
  final List<Map<String, dynamic>> addLessItems = [];
  @override
  void initState() {
    super.initState();
    loadCashData();
  }
  Future<void> loadCashData() async {
    setState(() => isLoading = true);
    final repo = CashFormRepository();
    final response = await repo.fetchCashLedgerupdate(stockid: widget.stockId);
    if (response != null && response.items != null) {
      // dispose old controllers
      for (final row in stockData) {
        final c = row['controller'];
        if (c is TextEditingController) c.dispose();
      }
      final List<Map<String, dynamic>> tempData = [];
      final result = response.items!;
      final items = result.map<Map<String, dynamic>>((it) {
        final details = it.detailsItems ?? [];
        final addLessList = details.map<Map<String, dynamic>>((d) {
          return {
            "OPERATION": d.operation ?? "KD",
            "amount": d.amount ?? 0.0,
            "title": d.description ?? "",
            "description": d.description ?? "",
            "CASH_DET_ID": d.cashDetId ?? 0,
            "CASH_SALE_ID": d.cashSaleId ?? 0,
          };
        }).toList();
        // DEBUG print
        print("---- API -> Row ----");
        print("Name: ${it.customerName}");
        print("details count: ${details.length}");
        print("mapped addLessList count: ${addLessList.length}");
        return {
          'itemid': it.customerId,
          'productName': it.customerName,
          'closingBalance': (it.cashBalance ?? 0),
          'difference': (it.difference is num)
              ? (it.difference as num).toDouble()
              : double.tryParse("${it.difference}") ?? 0.0,
          'imprest': it.imprest ?? "0",
          'stockDetailId': it.cashSaleId,
          'cashsaleidetails': details.isNotEmpty ? details.first.cashDetId ?? 0 : 0,

          'cashdetid': null,
          'totalStock': 0,
          'physicalStock': int.tryParse(it.imprest ?? "0") ?? 0,
          'controller': TextEditingController(
            text: (it.imprest ?? "0").toString(),
          ),
          'addLessList': addLessList, // ✅ assign final mapped list
        };
      }).toList();

      tempData.addAll(items);
      setState(() => stockData = tempData);
    }
    setState(() => isLoading = false);
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomStocktakeAppBar(title1: "Cash Sale"),
      body: BackgroundContainer(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : stockData.isEmpty
            ? const Center(child: Text("No data available"))
            : Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 3),
            Container(
              height: 55,
              width: size.width * 0.88,
              decoration: BoxDecoration(
                color: ConstColors.amber,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  "Cash Sale",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 6),
            buildTable(size),
            Buttons(
              submitName: "Submit",
              cancelName: "Cancel",
              isLoading: isLoading,
              onSubmit: () async {
                setState(() => isLoading = true);
                double totalClosing = 0.0;
                double totalStockSum = 0.0;
                double totalDifference = 0.0;
                for (final row in stockData) {
                  final closing = (row['closingBalance'] as num?)?.toDouble() ?? 0.0;
                  final total = (row['totalStock'] is num)
                      ? (row['totalStock'] as num).toDouble()
                      : double.tryParse(row['totalStock']?.toString() ?? '') ?? 0.0;
                  final diff = (row['difference'] is num)
                      ? (row['difference'] as num).toDouble()
                      : (total - closing);
                  totalClosing += closing;
                  totalStockSum += total;
                  totalDifference += diff;
                }
                final payload = {
                  "master_operation": 0,
                  "branch_id": widget.branchid.toString(),
                  "STORE_ID": widget.storeId.toString(),
                  "CREATED_BY": "1",
                  "UPDATED_BY": "1",
                  "CASH_DIFFER": totalDifference.toStringAsFixed(0),
                  "CASH_IN_HAND": totalStockSum.toStringAsFixed(0),
                  "IMPREST": totalClosing.toStringAsFixed(0),
                  "items": stockData.map((item) {
                    return {
                      "stock_id": widget.stockId,
                      "OPERATION": "KU",
                      "cash_sale_id": item['stockDetailId'] ?? 0,
                      "customer_id": item['itemid'] ?? 0,
                      "cash_balance": item['closingBalance'] ?? 0,
                      "imprest": item['totalStock'] ?? 0,
                      "difference": item['difference'] ?? 0,
                      "customer_name": item['productName'] ?? '',
                      "detailsitems": (item['addLessList'] as List<Map<String, dynamic>>?)?.map((e) {
                        return {
                          "OPERATION":"KDU",
                          "amount": e["amount"],
                          "description": e["description"] ?? e["title"] ?? "",
                          "CASH_DET_ID": e["cashsaleidetails"] ?? 0,
                          "CASH_SALE_ID": item['stockDetailId'] ?? 0,
                          "image1": e["image1"] ?? e["image"] ?? ""
                        };
                      }).toList() ?? [],
                    };
                  }).toList(),
                };
                final repo = CashFormRepository();
                final success = await repo.Cashformapply(payload);
                if (success) {
                  await loadCashData();
                }
                setState(() => isLoading = false);
              },
              onCancel: () async {
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
  Widget buildTable(Size size) {
    return Container(
      height: size.height * 0.75,
      width: size.width * 1,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Container(
            width: size.width * 1,
            height: size.height * 0.055,
            decoration: BoxDecoration(
              color: ConstColors.amber,
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Row(
              children: const [
                Expanded(flex: 3,  child:  Align(
                    alignment: Alignment.center,
                    child: Text('Product', style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold)))),
                Expanded(flex: 2, child:  Align(
                    alignment: Alignment.center,
                    child:  Text('Closing', style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold)))),
                Expanded(flex: 2, child:  Align(
                    alignment: Alignment.center,
                    child: Text('TotalSTK', style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold)))),
                Expanded(flex: 2, child: Align(
                    alignment: Alignment.center,
                    child: Text('Difference', style: TextStyle(color: Colors.white,fontSize: 12,fontWeight: FontWeight.bold)))),
              ],
            ),
          ),
       Expanded(
  child: ListView.builder(
    itemCount: stockData.length,
    itemBuilder: (context, index) {
      final item = stockData[index];
      final closing = (item['closingBalance'] as num).toDouble();
      final controller = item['controller'] as TextEditingController;
      final addLessList = (item['addLessList'] as List?)?.cast<Map<String, dynamic>>() ?? [];

      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        color: Colors.black87,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // === MASTER DATA HEADER ===
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Text(
                      item['productName'] ?? '',
                      style: const TextStyle(
                          color: Colors.amber,
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: Text(
                        closing.toStringAsFixed(0),
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: controller,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(fontSize: 12, color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Enter',
                        hintStyle: const TextStyle(color: Colors.white54),
                        isDense: true,
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(6),
                          borderSide: const BorderSide(color: Colors.amber),
                        ),
                      ),
                      onChanged: (val) {
                        final total = int.tryParse(val) ?? 0;
                        setState(() {
                          item['totalStock'] = total;
                          item['difference'] = total - closing;
                        });
                      },
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: Text(
                        (item['difference'] ?? 0).toString(),
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.edit_note, color: Colors.amber),
                    onPressed: () async {
                      await openStockDialog2(context, item, () {
                        setState(() {});
                      });
                    },
                  ),
                ],
              ),

              const Divider(color: Colors.amber, height: 10),

              // === DETAILS LIST (Add/Less) ===
              if (addLessList.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Add / Less Items:",
                      style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    ...addLessList.map((detail) {
                      final amount = (detail['amount'] ?? 0).toString();
                      final desc = detail['description'] ?? detail['title'] ?? '';
                      final image1 = detail['image1'] ?? '';

                      return Container(
                        margin: const EdgeInsets.only(bottom: 6),
                        padding: const EdgeInsets.all(6),
                        decoration: BoxDecoration(
                          color: Colors.white12,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: Text(
                                desc,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                            ),
                            Expanded(
                              flex: 2,
                              child: Text(
                                amount,
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 12),
                              ),
                            ),
                            if (image1.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  _showImagePreview(context, image1);
                                },
                                child: const Icon(Icons.image,
                                    color: Colors.amber, size: 20),
                              ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                )
              else
                const Text(
                  "No Add/Less items",
                  style: TextStyle(color: Colors.grey, fontSize: 11),
                ),
            ],
          ),
        ),
      );
    },
  ),
),

          Builder(
            builder: (_) {
              double totalClosing = 0.0;
              double totalStockSum = 0.0;
              double totalDifference = 0.0;
              for (final row in stockData) {
                final closing = (row['closingBalance'] as num?)?.toDouble() ?? 0.0;
                final total = (row['totalStock'] is num)
                    ? (row['totalStock'] as num).toDouble()
                    : double.tryParse(row['totalStock']?.toString() ?? '') ?? 0.0;
                final diff = (row['difference'] is num)
                    ? (row['difference'] as num).toDouble()
                    : (total - closing);
                totalClosing += closing;
                totalStockSum += total;
                totalDifference += diff;
              }
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),
                color: Colors.amber,
                child: Row(
                  children: [
                    const Expanded(
                      flex: 3,
                      child: Text('Totals:',style: TextStyle(
                          color: Colors.white,
                          fontSize: 12
                      )),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(totalClosing.toStringAsFixed(0),
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12
                            )),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(totalStockSum.toStringAsFixed(0),
                            style: TextStyle(
                                color: Colors.white,
                                fontSize: 12
                            )),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                        alignment: Alignment.center,
                        child: Text(totalDifference.toStringAsFixed(0),style: TextStyle(
                            color: Colors.white,
                            fontSize: 12
                        )),
                      ),
                    ),
                  ],
                ),
              );
            },
          )
        ],
      ),
    );
  }
  void _showImagePreview(BuildContext context, String imageData) {
  showDialog(
    context: context,
    builder: (_) {
      final isBase64 = imageData.startsWith('data:image') ||
          RegExp(r'^[A-Za-z0-9+/=]+$').hasMatch(imageData);
      final imageWidget = isBase64
          ? Image.memory(base64Decode(imageData.split(',').last))
          : Image.file(File(imageData));
      return Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: imageWidget,
        ),
      );
    },
  );
}

  Future<void> openStockDialog2(
      BuildContext context,
      Map<String, dynamic> item,
      VoidCallback refreshTable,
      ) async {
    final List<Map<String, dynamic>> addLessItems =
        (item['addLessList'] as List?)?.cast<Map<String, dynamic>>() ?? [];
    final closingBalance = (item['closingBalance'] as num?)?.toInt() ?? 0;
    final physicalController =
    TextEditingController(text: (item['physicalStock'] ?? 0).toString());
    double addLessTotal = 0.0;
    int totalStock = 0;
    int difference = 0;
    void calculateTotals() {
      final physical = int.tryParse(physicalController.text) ?? 0;
      addLessTotal = addLessItems.fold(
        0.0,
            (sum, e) => sum + (((e['amount'] ?? 0) as num).toDouble()),
      );
      totalStock = physical + addLessTotal.toInt();
      difference = totalStock - closingBalance;
    }
    calculateTotals();
    await showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item['productName'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text("Closing Balance: $closingBalance",
                      style: const TextStyle(fontSize: 14, color: Colors.grey)),
                ],
              ),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    buildStockInputField("Cash in Hand:", physicalController,
                            () {
                          setState(calculateTotals);
                        }),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () async {
                        await _openAddLessDialog(
                          context,
                              (value) {
                            setState(() {
                              addLessItems.add(value);
                              calculateTotals();
                            });
                          },
                        );
                      },
                      child: const Text("Add / Less"),
                    ),
                    if (addLessItems.isNotEmpty)
                      Column(
                        children: [
                          ...addLessItems.asMap().entries.map((entry) {
                            final index = entry.key;
                            final e = entry.value;
                            return ListTile(
                              title: Text(
                                e["description"]?.toString() ??
                                    e["title"]?.toString() ??
                                    "",
                              ),
                              subtitle:
                              Text((e["amount"] ?? 0).toStringAsFixed(2)),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit,
                                        color: Colors.blue),
                                    onPressed: () async {
                                      await _openAddLessDialog(
                                        context,
                                            (value) {
                                          setState(() {
                                            addLessItems[index] = value;
                                            calculateTotals();
                                          });
                                        },
                                        existingItem: e,
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete,
                                        color: Colors.red),
                                    onPressed: () {
                                      setState(() {
                                        addLessItems.removeAt(index);
                                        calculateTotals();
                                      });
                                    },
                                  ),
                                ],
                              ),
                            );
                          }),
                          Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              children: [
                                const SizedBox(
                                    width: 120, child: Text("Total Add/Less")),
                                Expanded(
                                    child:
                                    Text(addLessTotal.toStringAsFixed(2))),
                              ],
                            ),
                          ),
                        ],
                      ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                          color: Colors.amber,
                          borderRadius: BorderRadius.circular(8)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Total Stock: $totalStock",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("Difference: $difference",
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 16)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel")),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                  onPressed: () {
                    final physical = int.tryParse(physicalController.text) ?? 0;
                    final totalStock = physical + addLessTotal.toInt();
                    final difference = totalStock - closingBalance;

                    item['physicalStock'] = physical;
                    item['totalStock'] = totalStock;
                    item['difference'] = difference;
                    item['addLessList'] = addLessItems; // ✅ save changes

                    if (item['controller'] is TextEditingController) {
                      (item['controller'] as TextEditingController).text =
                          totalStock.toString();
                    }

                    refreshTable();
                    Navigator.pop(context);
                  },
                  child: const Text("Submit"),
                ),
              ],
            );
          },
        );
      },
    );
  }
  ///=== Add/Less Dialog ===
  Future<void> _openAddLessDialog(
      BuildContext context,
      Function(Map<String, dynamic>) onItemSaved, { // Changed the function signature
        Map<String, dynamic>? existingItem,
      }) async {
    final TextEditingController titleController = TextEditingController(text: existingItem?['description'] ?? '');
    final TextEditingController amountController = TextEditingController(text: existingItem?['amount']?.toString() ?? '');
    String? imagePath = existingItem?['image1'];
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(existingItem == null ? "Add / Less" : "Edit Add/Less"),
        content: StatefulBuilder(
          builder: (context, localSetState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
                const SizedBox(height: 10),
                TextField(controller: amountController, decoration: const InputDecoration(labelText: "Amount"), keyboardType: TextInputType.number),
                const SizedBox(height: 10),
                GestureDetector(
                  onTap: () async {
                    final picked = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70);
                    if (picked != null) {
                      localSetState(() {
                        imagePath = picked.path;
                      });
                    }
                  },
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    color: Colors.grey[300],
                    child: (imagePath != null && imagePath!.isNotEmpty)
                        ? Image.file(File(imagePath!), fit: BoxFit.cover)
                        : const Center(child: Text("Pick Image")),
                  ),
                )
              ],
            );
          },
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              final value = {
                "OPERATION": existingItem == null ? "KD" : "KDU",
                "amount": double.tryParse(amountController.text) ?? 0,
                "description": titleController.text,
                "CASH_DET_ID": existingItem?["CASH_DET_ID"] ?? 0,
                "CASH_SALE_ID": existingItem?["CASH_SALE_ID"] ?? 0,
                "image1": imagePath ?? ""
              };
              onItemSaved(value);
              Navigator.pop(context);
            },
            child: Text(existingItem == null ? "Add" : "Update"),
          ),
        ],
      ),
    );
  }
  Widget buildStockInputField(String label, TextEditingController controller, VoidCallback onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(flex: 2, child: Text(label)),
          Expanded(
            flex: 1,
            child: TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              onChanged: (_) => onChanged(),
              decoration: InputDecoration(
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}