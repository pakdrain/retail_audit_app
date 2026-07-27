import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

/// === DIALOG ===
Future<void> openStockDialog(BuildContext context, Map<String, dynamic> item, VoidCallback refreshTable) async {
  final physicalController = TextEditingController(text: (item['physicalStock'] ?? '').toString());

  // Persisted Add/Less list
  List<Map<String, dynamic>> addLessItems = List<Map<String, dynamic>>.from(item['addLessList'] ?? []);
  double addLessTotal = addLessItems.fold(0.0, (sum, e) => sum + ((e['amount'] ?? 0) as num).toDouble());

  int totalStock = 0;
  int difference = 0;
  final closingBalance = (item['closingBalance'] as num?)?.toInt() ?? 0;

  void calculateTotals() {
    final physical = int.tryParse(physicalController.text) ?? 0;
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
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['productName'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text("Closing Balance: $closingBalance", style: const TextStyle(fontSize: 14, color: Colors.grey)),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  buildStockInputField("Cash in Hand:", physicalController, () {
                    setState(() {
                      calculateTotals();
                    });
                  }),

                  const SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () async {
                      await _openAddLessDialog(context, setState, addLessItems, (value) {
                        addLessTotal += value;
                        calculateTotals();
                      });
                    },
                    child: const Text("Add / Less"),
                  ),

                  if (addLessItems.isNotEmpty)
                    Column(
                      children: [
                        ...addLessItems.map((e) => ListTile(
                          title: Text(e["description"]?.toString() ?? ""),
                          subtitle: Text((e["amount"] ?? 0).toString()),
                          trailing: (e["image1"] != null && e["image1"].toString().isNotEmpty)
                              ? Image.memory(
                            base64Decode(e["image1"]),
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          )
                              : null,
                        )),

                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 8.0),
                          child: Row(
                            children: [
                              const SizedBox(width: 100, child: Text("Total Add/Less")),
                              Expanded(child: Text(addLessTotal.toStringAsFixed(2))),
                            ],
                          ),
                        ),
                      ],
                    ),

                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(8)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total Stock: $totalStock", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        Text("Difference: $difference", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
                onPressed: () {
                  final physical = int.tryParse(physicalController.text) ?? 0;
                  final totalStock = physical + addLessTotal.toInt();
                  final difference = totalStock - closingBalance;

                  /// Persist back into item
                  item['physicalStock'] = physical;
                  item['totalStock'] = totalStock;
                  item['difference'] = difference;
                  item['addLessList'] = addLessItems;

                  if (item['controller'] is TextEditingController) {
                    (item['controller'] as TextEditingController).text = totalStock.toString();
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

/// === Add/Less Dialog ===
Future<void> _openAddLessDialog(
    BuildContext context,
    void Function(void Function()) setState,
    List<Map<String, dynamic>> addLessItems,
    Function(double) onValueAdded,
    ) async {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  String? base64Image;

  Future<void> pickImage(BuildContext context) async {
    final picker = ImagePicker();

    // Show dialog to choose source
    final source = await showDialog<ImageSource>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text("Select Image Source"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo, color: Colors.blue),
              title: const Text("Gallery"),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt, color: Colors.green),
              title: const Text("Camera"),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
          ],
        ),
      ),
    );

    if (source != null) {
      final picked = await picker.pickImage(source: source, imageQuality: 70);
      if (picked != null) {
        final bytes = await picked.readAsBytes();
        base64Image = base64Encode(bytes);
        debugPrint("Image picked and encoded to Base64 ✅");
      }
    }
  }

  await showDialog(
    context: context,
    builder: (_) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      title: const Text("Add / Less"),
      content: StatefulBuilder(
        builder: (context, localSetState) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
              const SizedBox(height: 10),
              TextField(
                controller: amountController,
                decoration: const InputDecoration(labelText: "Amount"),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 10),
              GestureDetector(
                onTap: () async {
                  await  pickImage(context);
                  localSetState(() {});
                },
                child: Container(
                  height: 100,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: (base64Image != null && base64Image!.isNotEmpty)
                      ? Image.memory(base64Decode(base64Image!), fit: BoxFit.cover)
                      : const Center(child: Text("Pick Image")),
                ),
              ),
            ],
          );
        },
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
        ElevatedButton(
          onPressed: () {
            final value = double.tryParse(amountController.text) ?? 0;
            setState(() {
              addLessItems.add({
                "OPERATION": "KD",
                "amount": value,
                "description": titleController.text,
                "CASH_DET_ID": 0,
                "CASH_SALE_ID": 0,
                "image1": base64Image ?? ""
              });
              onValueAdded(value);
            });
            Navigator.pop(context);
          },
          child: const Text("Add"),
        ),
      ],
    ),
  );
}


/// === Reusable Input ===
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