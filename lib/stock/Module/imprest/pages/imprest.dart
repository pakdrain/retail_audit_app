import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:retail_audit_app/stock/Module/report/pages/report.dart';
import 'package:retail_audit_app/stock/repository/imprest/imprest.dart';
import 'package:retail_audit_app/ui/widgets/reuseble_conatiner.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';
import '../widgets/image.dart';




class Imprestform extends StatefulWidget {
  final int auditId;
  final String? branchId;
  final String? storeId;
  final String? fromdate;
  final String? todate;

  const Imprestform({
    super.key,
    required this.auditId,  
    this.branchId,
    this.storeId,
    this.fromdate,
    this.todate,
  });

  @override
  State<Imprestform> createState() => _ImprestformState();
}

class _ImprestformState extends State<Imprestform> {
  bool isLoading = false;
  final TextEditingController imprestController =
  TextEditingController(text: "10000");
  final TextEditingController cashController = TextEditingController();
  final TextEditingController shortExcessController = TextEditingController();
  double addLessTotal = 0.0;

  // Store Add/Less details
  final List<Map<String, dynamic>> addLessItems = [];

  @override
  void initState() {
    super.initState();
    imprestController.addListener(_updateCalculation);
    cashController.addListener(_updateCalculation);
    _updateCalculation();
  }

  void _updateCalculation() {
    final imprest = double.tryParse(imprestController.text) ?? 0;
    final cash = double.tryParse(cashController.text) ?? 0;
    final result = imprest - cash - addLessTotal;
    shortExcessController.text = result.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
     // appBar: CustomStocktakeAppBar(title1: "Imprest"),
      body: BackgroundContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 53),
            Container(
              height: 55,
              width: size.width * 0.88,
              decoration: BoxDecoration(
                color: ConstColors.amber,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  "Imprest",
                  style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Container(
              padding: const EdgeInsets.all(8.0),
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  _buildRow("Imprest", imprestController),
                  _buildRow("Cash on Hand", cashController),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: ElevatedButton(
                      onPressed: _openAddLessDialog,
                      child: const Text("Add / Less"),
                    ),
                  ),
                  if (addLessItems.isNotEmpty)
                    Column(
                      children: [
                        ...addLessItems.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;

                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: item["image"] != null
                                  ? Image.file(File(item["image"]), width: 40, height: 40, fit: BoxFit.cover)
                                  : const Icon(Icons.image_not_supported),
                              title: Text(item["title"]),
                              subtitle: Text(item["amount"].toStringAsFixed(2)),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.edit, color: Colors.blue),
                                    onPressed: () => _openAddLessDialog(
                                      existingItem: item,
                                      index: index,
                                    ),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.delete, color: Colors.red),
                                    onPressed: () => _deleteItem(index),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              const SizedBox(width: 100, child: Text("Total Add/Less")),
                              Expanded(
                                child: Text(addLessTotal.toStringAsFixed(2)),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),

                  _buildRow("Short/Excess", shortExcessController,
                      readOnly: true),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Buttons(
              submitName: "Submit",
              cancelName: "Report",
              isLoading: isLoading,

              onSubmit: () async {
                setState(() => isLoading = true);

                // Convert images to base64 for all add/less items
                final List<Map<String, dynamic>> processedItems = [];

                for (var item in addLessItems) {
                  String imageBase64 = "";
                  if (item["image"] != null && item["image"].toString().isNotEmpty) {
                    imageBase64 = await convertImageToBase64(item["image"]);
                  }

                  processedItems.add({
                    "OPERATION": "KID",
                    "amount": item["amount"],
                    "description": item["title"],
                    "image1": imageBase64, // Now this is base64, not file path
                  });
                }

                final payload = {
                  "master_operation": 0,
                  "items": [
                    {
                      "stock_id": widget.auditId,
                      "OPERATION": "KI",
                      "difference": shortExcessController.text,
                      "imprest_balance": imprestController.text,
                      "cash_in_hand": cashController.text,
                      "detailsitems": processedItems,
                    }
                  ],
                };

                final repo = ImprestFormRepository();
                final success = await repo.imprestformapply(payload);

                if (success) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Submit Successful")),
                  );
                }

                setState(() => isLoading = false);
              },

              onCancel: () async {
                setState(() => isLoading = true);

                // Convert images to base64 for all add/less items
                final List<Map<String, dynamic>> processedItems = [];

                for (var item in addLessItems) {
                  String imageBase64 = "";
                  if (item["image"] != null && item["image"].toString().isNotEmpty) {
                    imageBase64 = await convertImageToBase64(item["image"]);
                  }

                  processedItems.add({
                    "OPERATION": "KID",
                    "amount": item["amount"],
                    "description": item["title"],
                    "image1": imageBase64, // Now this is base64, not file path
                  });
                }

                final payload = {
                  "master_operation": 0,
                  "items": [
                    {
                      "stock_id": widget.auditId,
                      "OPERATION": "KI",
                      "difference": shortExcessController.text,
                      "imprest_balance": imprestController.text,
                      "cash_in_hand": cashController.text,
                      "detailsitems": processedItems,
                    }
                  ],
                };

                final repo = ImprestFormRepository();

                try {
                  final success = await repo.imprestformapply(payload);
                  if (success) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => Reportform()),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Failed to submit form. Please try again.')),
                    );
                  }
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('An error occurred: ${e.toString()}')),
                  );
                } finally {
                  setState(() => isLoading = false);
                }
              },),
            SizedBox(height: 10,),
  Padding(
    padding: const EdgeInsets.only(left: 18.0,right: 18),
    child: ResuableContainer1(title: "Freezer Information", showScanIcon: true,),
  ),
            StockTakeImages(stockId: widget.auditId!)


          ],
        ),
      ),
    );
  }

// Inside your state class

  // Future<void> _openAddLessDialog({Map<String, dynamic>? existingItem, int? index}) async {
  //   final TextEditingController titleController = TextEditingController(
  //     text: existingItem?["title"] ?? "",
  //   );
  //   final TextEditingController amountController = TextEditingController(
  //     text: existingItem?["amount"]?.toString() ?? "",
  //   );
  //   String? imagePath = existingItem?["image"];

  //   await showDialog(
  //     context: context,
  //     builder: (_) => AlertDialog(
  //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
  //       title: Text(existingItem == null ? "Add / Less" : "Edit Entry"),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           TextField(
  //             controller: titleController,
  //             decoration: const InputDecoration(labelText: "Title"),
  //           ),
  //           const SizedBox(height: 10),
  //           TextField(
  //             controller: amountController,
  //             decoration: const InputDecoration(labelText: "Amount"),
  //             keyboardType: TextInputType.number,
  //           ),
  //           const SizedBox(height: 10),
  //           GestureDetector(
  //             onTap: () async {
  //               final picked = await ImagePicker().pickImage(
  //                   source: ImageSource.gallery, imageQuality: 70);
  //               if (picked != null) {
  //                 setState(() {
  //                   imagePath = picked.path;
  //                 });
  //               }
  //             },
  //             child: Container(
  //               height: 100,
  //               width: double.infinity,
  //               color: Colors.grey[300],
  //               child: imagePath != null
  //                   ? Image.file(File(imagePath!), fit: BoxFit.cover)
  //                   : const Center(child: Text("Pick Image")),
  //             ),
  //           ),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(
  //           onPressed: () => Navigator.pop(context),
  //           child: const Text("Cancel"),
  //         ),
  //         ElevatedButton(
  //           onPressed: () {
  //             final value = double.tryParse(amountController.text) ?? 0;

  //             setState(() {
  //               if (existingItem == null) {
  //                 // ADD NEW
  //                 addLessItems.add({
  //                   "title": titleController.text,
  //                   "amount": value,
  //                   "image": imagePath,
  //                 });
  //               } else {
  //                 // EDIT EXISTING
  //                 addLessItems[index!] = {
  //                   "title": titleController.text,
  //                   "amount": value,
  //                   "image": imagePath,
  //                 };
  //               }
  //               _recalculateTotal();
  //             });

  //             Navigator.pop(context);
  //           },
  //           child: Text(existingItem == null ? "Add" : "Update"),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  void _deleteItem(int index) {
    setState(() {
      addLessItems.removeAt(index);
      _recalculateTotal();
    });
  }

  // void _recalculateTotal() {
  //   addLessTotal = addLessItems.fold(
  //     0.0,
  //         (sum, item) => sum + (item["amount"] ?? 0),
  //   );
  // }
Future<void> _openAddLessDialog({Map<String, dynamic>? existingItem, int? index}) async {
  final TextEditingController titleController = TextEditingController(
    text: existingItem?["title"] ?? "",
  );
  final TextEditingController amountController = TextEditingController(
    text: existingItem?["amount"]?.toString() ?? "",
  );
  String? imagePath = existingItem?["image"];
  String selectedType = existingItem?["type"] ?? "Add"; // ✅ Default is Add

  await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: Text(existingItem == null ? "Add / Less" : "Edit Entry"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          DropdownButtonFormField<String>(
            value: selectedType,
            decoration: const InputDecoration(labelText: "Type"),
            items: const [
              DropdownMenuItem(value: "Add", child: Text("Add")),
              DropdownMenuItem(value: "Less", child: Text("Less")),
            ],
            onChanged: (value) {
              selectedType = value!;
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: titleController,
            decoration: const InputDecoration(labelText: "Title"),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: amountController,
            decoration: const InputDecoration(labelText: "Amount"),
            keyboardType: TextInputType.number,
          ),
          const SizedBox(height: 10),
          GestureDetector(
            onTap: () async {
              final picked = await ImagePicker().pickImage(
                  source: ImageSource.gallery, imageQuality: 70);
              if (picked != null) {
                setState(() {
                  imagePath = picked.path;
                });
              }
            },
            child: Container(
              height: 100,
              width: double.infinity,
              color: Colors.grey[300],
              child: imagePath != null
                  ? Image.file(File(imagePath!), fit: BoxFit.cover)
                  : const Center(child: Text("Pick Image")),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            final value = double.tryParse(amountController.text) ?? 0;

            setState(() {
              final itemData = {
                "type": selectedType,
                "title": titleController.text,
                "amount": value,
                "image": imagePath,
              };

              if (existingItem == null) {
                addLessItems.add(itemData);
              } else {
                addLessItems[index!] = itemData;
              }
              _recalculateTotal();
            });

            Navigator.pop(context);
          },
          child: Text(existingItem == null ? "Add" : "Update"),
        ),
      ],
    ),
  );
}

void _recalculateTotal() {
  addLessTotal = addLessItems.fold(0.0, (sum, item) {
    double amount = item["amount"] ?? 0;
    if (item["type"] == "Less") {
      return sum - amount; // ✅ subtract if Less
    } else {
      return sum + amount; // ✅ add if Add
    }
  });
  _updateCalculation();
}

  Future<String> convertImageToBase64(String imagePath) async {
    try {
      final bytes = await File(imagePath).readAsBytes();
      return base64Encode(bytes);
    } catch (e) {
      print("Base64 conversion error: $e");
      return "";
    }
  }
  Widget _buildRow(String label, TextEditingController controller,
      {bool readOnly = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          SizedBox(width: 100, child: Text(label)),
          Expanded(
            child: TextField(
              controller: controller,
              readOnly: readOnly,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
