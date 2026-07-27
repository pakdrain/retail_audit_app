import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:retail_audit_app/stock/repository/imprest/imprest.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';

class updateImprestform extends StatefulWidget {
  final dynamic stockId;
  final dynamic branchid;
  const updateImprestform({super.key, required this.stockId, this.branchid});

  @override
  State<updateImprestform> createState() => _updateImprestformState();
}

class _updateImprestformState extends State<updateImprestform> {
  bool isLoading = false;
  final TextEditingController imprestController =
  TextEditingController(text: "10000");
  final TextEditingController cashController = TextEditingController();
  final TextEditingController shortExcessController = TextEditingController();
  double addLessTotal = 0.0;
  final List<Map<String, dynamic>> addLessItems = [];

  @override
  void initState() {
    super.initState();
    imprestController.addListener(_updateCalculation);
    cashController.addListener(_updateCalculation);
    _updateCalculation();
    loadCashData();
  }

  late dynamic imprestoid;
  late dynamic imprestdetid;

  Future<void> loadCashData() async {
    setState(() => isLoading = true);
    final repo = ImprestFormRepository();
    final response = await repo.fetchimprestupdate(stockid: widget.stockId);

    if (response != null) {
      imprestController.text = response.imprestBalance ?? "0";
      cashController.text = response.cashInHand ?? "0";
      shortExcessController.text = response.difference ?? "0";

      imprestoid = response.imprestId;
      if (response.items != null && response.items!.isNotEmpty) {
        imprestdetid = response.items!.first.imprestDetId;
      } else {
        imprestdetid = null;
      }

      addLessItems.clear();
      if (response.items != null) {
        for (var item in response.items!) {
          addLessItems.add({
            "title": item.description ?? "",
            "amount": (item.amount ?? 0).toDouble(),
            "image": item.image1, // base64 string directly from API
            "imprest_det_id": item.imprestDetId,
          });
          addLessTotal += (item.amount ?? 0).toDouble();
        }
      }

      _updateCalculation();
    }

    setState(() => isLoading = false);
  }

  void _updateCalculation() {
    final imprest = double.tryParse(imprestController.text) ?? 0;
    final cash = double.tryParse(cashController.text) ?? 0;
    final result = imprest - cash - addLessTotal;
    shortExcessController.text = result.toStringAsFixed(2);
  }

  /// PICK IMAGE AND RETURN BASE64
  Future<String?> _pickImageAsBase64() async {
    final picked =
    await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70);
    if (picked != null) {
      final bytes = await picked.readAsBytes();
      return base64Encode(bytes);
    }
    return null;
  }
  Widget _buildImageWidget(String imageData) {
    try {
      if (imageData.startsWith("/9j") || imageData.startsWith("iVB") || imageData.startsWith("R0l")) {
        final bytes = base64Decode(imageData.replaceAll("\r\n", "").replaceAll("\n", ""));
        return Image.memory(bytes, fit: BoxFit.cover);
      }

      if (imageData.startsWith("/") || imageData.startsWith("file")) {
        return Image.file(File(imageData), fit: BoxFit.cover);
      }

      return const Icon(Icons.image_not_supported);
    } catch (e) {
      return const Icon(Icons.broken_image, color: Colors.red);
    }
  }


  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomStocktakeAppBar(title1: "Imprest"),
      body: BackgroundContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 33),
            Container(
              height: 55,
              width: size.width * 0.88,
              decoration: BoxDecoration(
                color: ConstColors.amber,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Center(
                child: Text(
                  "Imprest Update",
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
                        const SizedBox(height: 10),
                        ...addLessItems.asMap().entries.map((entry) {
                          final index = entry.key;
                          final item = entry.value;
                          return Card(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            child: ListTile(
                              leading: SizedBox(
                                width: 50,
                                height: 50,
                                child: (item["image"] != null && item["image"] != "")
                                    ? _buildImageWidget(item["image"])
                                    : const Icon(Icons.receipt),
                              ),


                              title: Text(item["title"]),
                              subtitle: Text(
                                  "Amount: ${item["amount"].toStringAsFixed(2)}"),
                              onTap: () => _openAddLessDialog(
                                  editIndex: index, existingItem: item),
                              trailing: IconButton(
                                icon:
                                const Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  setState(() {
                                    addLessTotal -= item["amount"];
                                    addLessItems.removeAt(index);
                                    _updateCalculation();
                                  });
                                },
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  _buildRow("Short/Excess", shortExcessController,
                      readOnly: true),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Buttons(
              isLoading: isLoading,
              onSubmit: () async {
                setState(() => isLoading = true);

                final payload = {
                  "master_operation": 0,
                  "items": [
                    {
                      "stock_id": widget.stockId,
                      "OPERATION": "KIU",
                      "difference": shortExcessController.text,
                      "imprest_balance": imprestController.text,
                      "cash_in_hand": cashController.text,
                      "imprest_id": imprestoid,
                      "detailsitems": addLessItems.map((item) {
                        final bool isExisting = item.containsKey("imprest_det_id") &&
                            item["imprest_det_id"] != null;
                        return {
                          "OPERATION": isExisting ? "KIDU" : "KID",
                          "amount": item["amount"],
                          "description": item["title"],
                          "imprest_det_id":
                          isExisting ? item["imprest_det_id"] : null,
                          "imprest_id": imprestoid,
                          "image1": item["image"] ?? "" // already Base64
                        };
                      }).toList(),
                    }
                  ],
                };

                final repo = ImprestFormRepository();
                final success = await repo.imprestformapplyupdate(payload);
                if (success) {}
                setState(() => isLoading = false);
              },
              onCancel: () {},
            )
          ],
        ),
      ),
    );
  }

  Future<void> _openAddLessDialog(
      {int? editIndex, Map<String, dynamic>? existingItem}) async {
    final TextEditingController titleController =
    TextEditingController(text: existingItem?["title"] ?? "");
    final TextEditingController amountController = TextEditingController(
        text: existingItem != null ? existingItem["amount"].toString() : "");
    String? imageBase64 = existingItem?["image"];

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: Text(editIndex != null ? "Edit Item" : "Add / Less"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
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
                final base64Img = await _pickImageAsBase64();
                if (base64Img != null) {
                  setState(() {
                    imageBase64 = base64Img;
                  });
                }
              },
              child: Container(
                height: 100,
                width: double.infinity,
                color: Colors.grey[300],
                child: imageBase64 != null && imageBase64 != ""
                    ? Image.memory(base64Decode(imageBase64!),
                    fit: BoxFit.cover)
                    : const Center(child: Text("Pick Image")),
              ),
            )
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
                if (editIndex != null) {
                  addLessTotal -= addLessItems[editIndex]["amount"];
                  addLessTotal += value;
                  final existingItem = addLessItems[editIndex];
                  addLessItems[editIndex] = {
                    "title": titleController.text,
                    "amount": value,
                    "image": imageBase64,
                    "imprest_det_id": existingItem["imprest_det_id"],
                  };
                } else {
                  addLessTotal += value;
                  addLessItems.add({
                    "title": titleController.text,
                    "amount": value,
                    "image": imageBase64,
                    "imprest_det_id": null,
                  });
                }
                _updateCalculation();
              });
              Navigator.pop(context);
            },
            child: Text(editIndex != null ? "Update" : "Add"),
          ),
        ],
      ),
    );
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
