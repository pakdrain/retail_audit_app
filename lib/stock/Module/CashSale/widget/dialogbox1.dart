// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// /// === MAIN STOCK DIALOG ===
// Future<void> openStockDialog1(
//     BuildContext context,
//     Map<String, dynamic> item,
//     VoidCallback refreshTable,
//     ) async {
//   // Directly reference the original list from the item map
//   final List<Map<String, dynamic>> addLessItems = (item['addLessList'] as List?)?.cast<Map<String, dynamic>>() ?? [];
//
//   final closingBalance = (item['closingBalance'] as num?)?.toInt() ?? 0;
//   final physicalController = TextEditingController(text: (item['physicalStock'] ?? 0).toString());
//
//   // These will be updated inside the StatefulBuilder
//   double addLessTotal = 0.0;
//   int totalStock = 0;
//   int difference = 0;
//
//   void calculateTotals() {
//     final physical = int.tryParse(physicalController.text) ?? 0;
//     addLessTotal = addLessItems.fold(0.0, (sum, e) => sum + (((e['amount'] ?? 0) as num).toDouble()));
//     totalStock = physical + addLessTotal.toInt();
//     difference = totalStock - closingBalance;
//
//     // DEBUG live
//     print("====== Stock Dialog Data ======");
//     print("Product: ${item['productName']}");
//     print("Closing Balance: $closingBalance");
//     print("Physical Stock (TextField): $physical");
//     print("Add/Less Total: $addLessTotal");
//     print("Total Stock: $totalStock");
//     print("Difference: $difference");
//     print("Add/Less Items: ${addLessItems.map((e) => e['description']).toList()}");
//     print("===============================");
//   }
//
//   calculateTotals();
//
//   await showDialog(
//     context: context,
//     builder: (context) {
//       return StatefulBuilder(
//         builder: (context, setState) {
//           return AlertDialog(
//             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//             title: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(item['productName'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
//                 const SizedBox(height: 4),
//                 Text("Closing Balance: $closingBalance", style: const TextStyle(fontSize: 14, color: Colors.grey)),
//               ],
//             ),
//             content: SingleChildScrollView(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   buildStockInputField("Physical Stock:", physicalController, () {
//                     setState(calculateTotals);
//                   }),
//                   const SizedBox(height: 10),
//                   ElevatedButton(
//                     onPressed: () async {
//                       await _openAddLessDialog(
//                         context,
//                             (value) {
//                           // Correctly add to the list and then update state
//                           setState(() {
//                             addLessItems.add(value);
//                             calculateTotals();
//                           });
//                         },
//                       );
//                     },
//                     child: const Text("Add / Less"),
//                   ),
//                   if (addLessItems.isNotEmpty)
//                     Column(
//                       children: [
//                         ...addLessItems.asMap().entries.map((entry) {
//                           final index = entry.key;
//                           final e = entry.value;
//                           return ListTile(
//                             title: Text(e["description"]?.toString() ?? ""),
//                             subtitle: Text((e["amount"] ?? 0).toString()),
//                             trailing: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 if ((e["image"] ?? e["image1"]) != null && (e["image"] ?? e["image1"]).toString().isNotEmpty)
//                                   Image.file(File((e["image"] ?? e["image1"]).toString()), width: 40, height: 40, fit: BoxFit.cover),
//                                 IconButton(
//                                   icon: const Icon(Icons.edit, color: Colors.blue),
//                                   onPressed: () async {
//                                     await _openAddLessDialog(
//                                       context,
//                                           (value) {
//                                         // Correctly update the list and then update state
//                                         setState(() {
//                                           addLessItems[index] = value;
//                                           calculateTotals();
//                                         });
//                                       },
//                                       existingItem: e,
//                                     );
//                                   },
//                                 ),
//                                 IconButton(
//                                   icon: const Icon(Icons.delete, color: Colors.red),
//                                   onPressed: () {
//                                     setState(() {
//                                       addLessItems.removeAt(index);
//                                       calculateTotals();
//                                     });
//                                   },
//                                 ),
//                               ],
//                             ),
//                           );
//                         }),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(vertical: 8.0),
//                           child: Row(
//                             children: [
//                               const SizedBox(width: 120, child: Text("Total Add/Less")),
//                               Expanded(child: Text(addLessTotal.toStringAsFixed(2))),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   const SizedBox(height: 12),
//                   Container(
//                     padding: const EdgeInsets.all(12),
//                     decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(8)),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text("Total Stock: $totalStock", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                         Text("Difference: $difference", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             actions: [
//               TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
//               ElevatedButton(
//                 style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
//                 onPressed: () {
//                   final physical = int.tryParse(physicalController.text) ?? 0;
//                   final totalStock = physical + addLessTotal.toInt();
//                   final difference = totalStock - closingBalance;
//
//                   // persist back into the row
//                   item['physicalStock'] = physical;
//                   item['totalStock'] = totalStock;
//                   item['difference'] = difference;
//                   // The addLessItems list is already a reference to the original, so no need to re-assign.
//                   // item['addLessList'] = addLessItems;
//
//                   // reflect into table input if present
//                   if (item['controller'] is TextEditingController) {
//                     (item['controller'] as TextEditingController).text = totalStock.toString();
//                   }
//
//                   refreshTable();
//                   Navigator.pop(context);
//                 },
//                 child: const Text("Submit"),
//               ),
//             ],
//           );
//         },
//       );
//     },
//   );
// }
//
// /// === Add/Less Dialog ===
// Future<void> _openAddLessDialog(
//     BuildContext context,
//     Function(Map<String, dynamic>) onItemSaved, { // Changed the function signature
//       Map<String, dynamic>? existingItem,
//     }) async {
//   final TextEditingController titleController = TextEditingController(text: existingItem?['description'] ?? '');
//   final TextEditingController amountController = TextEditingController(text: existingItem?['amount']?.toString() ?? '');
//   String? imagePath = existingItem?['image1'];
//
//   await showDialog(
//     context: context,
//     builder: (_) => AlertDialog(
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//       title: Text(existingItem == null ? "Add / Less" : "Edit Add/Less"),
//       content: StatefulBuilder(
//         builder: (context, localSetState) {
//           return Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
//               const SizedBox(height: 10),
//               TextField(controller: amountController, decoration: const InputDecoration(labelText: "Amount"), keyboardType: TextInputType.number),
//               const SizedBox(height: 10),
//               GestureDetector(
//                 onTap: () async {
//                   final picked = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70);
//                   if (picked != null) {
//                     localSetState(() {
//                       imagePath = picked.path;
//                     });
//                   }
//                 },
//                 child: Container(
//                   height: 100,
//                   width: double.infinity,
//                   color: Colors.grey[300],
//                   child: (imagePath != null && imagePath!.isNotEmpty)
//                       ? Image.file(File(imagePath!), fit: BoxFit.cover)
//                       : const Center(child: Text("Pick Image")),
//                 ),
//               )
//             ],
//           );
//         },
//       ),
//       actions: [
//         TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
//         ElevatedButton(
//           onPressed: () {
//             final value = {
//               "OPERATION": existingItem == null ? "KD" : "KDU",
//               "amount": double.tryParse(amountController.text) ?? 0,
//               "description": titleController.text,
//               "CASH_DET_ID": existingItem?["CASH_DET_ID"] ?? 0,
//               "CASH_SALE_ID": existingItem?["CASH_SALE_ID"] ?? 0,
//               "image1": imagePath ?? ""
//             };
//             // Call the callback to update the parent state
//             onItemSaved(value);
//             Navigator.pop(context);
//           },
//           child: Text(existingItem == null ? "Add" : "Update"),
//         ),
//       ],
//     ),
//   );
// }
//
// //
// // /// === MAIN STOCK DIALOG ===
// // Future<void> openStockDialog1(
// //     BuildContext context,
// //     Map<String, dynamic> item,
// //     VoidCallback refreshTable,
// //     ) async {
// //   List<Map<String, dynamic>> addLessItems =
// //   List<Map<String, dynamic>>.from(item['addLessList'] ?? const []);
// //
// //   // DEBUG: what did we receive into the dialog?
// //   print("Dialog received Add/Less length: ${addLessItems.length}");
// //   print("Dialog received Add/Less List: $addLessItems");
// //
// //   final closingBalance = (item['closingBalance'] as num?)?.toInt() ?? 0;
// //   final physicalController = TextEditingController(text: (item['physicalStock'] ?? 0).toString());
// //
// //   double addLessTotal = addLessItems.fold(0.0, (sum, e) => sum + (((e['amount'] ?? 0) as num).toDouble()));
// //   int totalStock = 0;
// //   int difference = 0;
// //
// //   void calculateTotals() {
// //     final physical = int.tryParse(physicalController.text) ?? 0;
// //     addLessTotal = addLessItems.fold(0.0, (sum, e) => sum + (((e['amount'] ?? 0) as num).toDouble()));
// //     totalStock = physical + addLessTotal.toInt();
// //     difference = totalStock - closingBalance;
// //
// //     // DEBUG live
// //     print("====== Stock Dialog Data ======");
// //     print("Product: ${item['productName']}");
// //     print("Closing Balance: $closingBalance");
// //     print("Physical Stock (TextField): $physical");
// //     print("Add/Less Total: $addLessTotal");
// //     print("Total Stock: $totalStock");
// //     print("Difference: $difference");
// //     print("Add/Less Items: ${addLessItems.map((e) => e['description']).toList()}");
// //     print("===============================");
// //   }
// //
// //   calculateTotals();
// //
// //   await showDialog(
// //     context: context,
// //     builder: (context) {
// //       return StatefulBuilder(
// //         builder: (context, setState) {
// //           return AlertDialog(
// //             shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //             title: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(item['productName'] ?? '', style: const TextStyle(fontWeight: FontWeight.bold)),
// //                 const SizedBox(height: 4),
// //                 Text("Closing Balance: $closingBalance", style: const TextStyle(fontSize: 14, color: Colors.grey)),
// //               ],
// //             ),
// //             content: SingleChildScrollView(
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   buildStockInputField("Physical Stock:", physicalController, () {
// //                     setState(calculateTotals);
// //                   }),
// //                   const SizedBox(height: 10),
// //                   ElevatedButton(
// //                     onPressed: () async {
// //                       await _openAddLessDialog(
// //                         context,
// //                         setState,
// //                         addLessItems,
// //                             (value) {
// //                           addLessItems.add(value);
// //                           calculateTotals();
// //                         },
// //                       );
// //                     },
// //                     child: const Text("Add / Less"),
// //                   ),
// //                   if (addLessItems.isNotEmpty)
// //                     Column(
// //                       children: [
// //                         ...addLessItems.asMap().entries.map((entry) {
// //                           final index = entry.key;
// //                           final e = entry.value;
// //                           return ListTile(
// //                             title: Text(e["description"]?.toString() ?? ""),
// //                             subtitle: Text((e["amount"] ?? 0).toString()),
// //                             trailing: Row(
// //                               mainAxisSize: MainAxisSize.min,
// //                               children: [
// //                                 if ((e["image"] ?? e["image1"]) != null && (e["image"] ?? e["image1"]).toString().isNotEmpty)
// //                                   Image.file(File((e["image"] ?? e["image1"]).toString()), width: 40, height: 40, fit: BoxFit.cover),
// //                                 IconButton(
// //                                   icon: const Icon(Icons.edit, color: Colors.blue),
// //                                   onPressed: () async {
// //                                     await _openAddLessDialog(
// //                                       context,
// //                                       setState,
// //                                       addLessItems,
// //                                           (value) {
// //                                         addLessItems[index] = value;
// //                                         calculateTotals();
// //                                       },
// //                                       existingItem: e,
// //                                     );
// //                                   },
// //                                 ),
// //                                 IconButton(
// //                                   icon: const Icon(Icons.delete, color: Colors.red),
// //                                   onPressed: () {
// //                                     setState(() {
// //                                       addLessItems.removeAt(index);
// //                                       calculateTotals();
// //                                     });
// //                                   },
// //                                 ),
// //                               ],
// //                             ),
// //                           );
// //                         }),
// //                         Padding(
// //                           padding: const EdgeInsets.symmetric(vertical: 8.0),
// //                           child: Row(
// //                             children: [
// //                               const SizedBox(width: 120, child: Text("Total Add/Less")),
// //                               Expanded(child: Text(addLessTotal.toStringAsFixed(2))),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //                   const SizedBox(height: 12),
// //                   Container(
// //                     padding: const EdgeInsets.all(12),
// //                     decoration: BoxDecoration(color: Colors.amber, borderRadius: BorderRadius.circular(8)),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text("Total Stock: $totalStock", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //                         Text("Difference: $difference", style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             actions: [
// //               TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
// //               ElevatedButton(
// //                 style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
// //                 onPressed: () {
// //                   final physical = int.tryParse(physicalController.text) ?? 0;
// //                   final totalStock = physical + addLessTotal.toInt();
// //                   final difference = totalStock - closingBalance;
// //
// //                   // persist back into the row
// //                   item['physicalStock'] = physical;
// //                   item['totalStock'] = totalStock;
// //                   item['difference'] = difference;
// //                   item['addLessList'] = addLessItems;
// //
// //                   // reflect into table input if present
// //                   if (item['controller'] is TextEditingController) {
// //                     (item['controller'] as TextEditingController).text = totalStock.toString();
// //                   }
// //
// //                   refreshTable();
// //                   Navigator.pop(context);
// //                 },
// //                 child: const Text("Submit"),
// //               ),
// //             ],
// //           );
// //         },
// //       );
// //     },
// //   );
// // }
// //
// // /// === Add/Less Dialog ===
// // Future<void> _openAddLessDialog(
// //     BuildContext context,
// //     void Function(void Function()) setState,
// //     List<Map<String, dynamic>> addLessItems,
// //     Function(Map<String, dynamic>) onItemSaved, {
// //       Map<String, dynamic>? existingItem,
// //     }) async {
// //   final TextEditingController titleController = TextEditingController(text: existingItem?['description'] ?? '');
// //   final TextEditingController amountController = TextEditingController(text: existingItem?['amount']?.toString() ?? '');
// //   String? imagePath = existingItem?['image1'];
// //
// //   await showDialog(
// //     context: context,
// //     builder: (_) => AlertDialog(
// //       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //       title: Text(existingItem == null ? "Add / Less" : "Edit Add/Less"),
// //       content: StatefulBuilder(
// //         builder: (context, localSetState) {
// //           return Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               TextField(controller: titleController, decoration: const InputDecoration(labelText: "Title")),
// //               const SizedBox(height: 10),
// //               TextField(controller: amountController, decoration: const InputDecoration(labelText: "Amount"), keyboardType: TextInputType.number),
// //               const SizedBox(height: 10),
// //               GestureDetector(
// //                 onTap: () async {
// //                   final picked = await ImagePicker().pickImage(source: ImageSource.gallery, imageQuality: 70);
// //                   if (picked != null) {
// //                     localSetState(() {
// //                       imagePath = picked.path;
// //                     });
// //                   }
// //                 },
// //                 child: Container(
// //                   height: 100,
// //                   width: double.infinity,
// //                   color: Colors.grey[300],
// //                   child: (imagePath != null && imagePath!.isNotEmpty)
// //                       ? Image.file(File(imagePath!), fit: BoxFit.cover)
// //                       : const Center(child: Text("Pick Image")),
// //                 ),
// //               )
// //             ],
// //           );
// //         },
// //       ),
// //       actions: [
// //         TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
// //         ElevatedButton(
// //           onPressed: () {
// //             final value = {
// //               "OPERATION": existingItem == null ? "KD" : "KDU",
// //               "amount": double.tryParse(amountController.text) ?? 0,
// //               "description": titleController.text,
// //               "CASH_DET_ID": existingItem?["CASH_DET_ID"] ?? 0,
// //               "CASH_SALE_ID": existingItem?["CASH_SALE_ID"] ?? 0,
// //               "image1": imagePath ?? ""
// //             };
// //             setState(() {
// //               onItemSaved(value);
// //             });
// //             Navigator.pop(context);
// //           },
// //           child: Text(existingItem == null ? "Add" : "Update"),
// //         ),
// //       ],
// //     ),
// //   );
// //}
//
// /// === Reusable Input ===
// Widget buildStockInputField(String label, TextEditingController controller, VoidCallback onChanged) {
//   return Padding(
//     padding: const EdgeInsets.symmetric(vertical: 4),
//     child: Row(
//       children: [
//         Expanded(flex: 2, child: Text(label)),
//         Expanded(
//           flex: 1,
//           child: TextField(
//             controller: controller,
//             keyboardType: TextInputType.number,
//             onChanged: (_) => onChanged(),
//             decoration: InputDecoration(
//               isDense: true,
//               contentPadding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//               border: OutlineInputBorder(borderRadius: BorderRadius.circular(6)),
//             ),
//           ),
//         ),
//       ],
//     ),
//   );
// }
// //
// //
//
//
//
//
// // /// === MAIN STOCK DIALOG ===
// // Future<void> openStockDialog1(
// //     BuildContext context,
// //     Map<String, dynamic> item,
// //     VoidCallback refreshTable,
// //     ) async {
// //
// //   List<Map<String, dynamic>> addLessItems =
// //   List<Map<String, dynamic>>.from(item['addLessList'] ?? []);
// //   print("Dialog received Add/Less List: ${item['addLessList']}");
// //
// //   double addLessTotal =
// //   addLessItems.fold(0.0, (sum, e) => sum + (e['amount'] as double));
// //
// //   int totalStock = 0;
// //   int difference = 0;
// //   final closingBalance = (item['closingBalance'] as num?)?.toInt() ?? 0;
// //   final physicalController =
// //   TextEditingController(text: (item['physicalStock'] ?? '').toString());
// //
// //   void calculateTotals() {
// //     final physical = int.tryParse(physicalController.text) ?? 0;
// //     totalStock = physical + addLessTotal.toInt();
// //     difference = totalStock - closingBalance;
// //   }
// //
// //   calculateTotals();
// //
// //   // ✅ DEBUG PRINT
// //   print("Product: ${item['productName']}");
// //   print("Closing Balance: $closingBalance");
// //   print("Add/Less Total: $addLessTotal");
// //   print("Total Stock: $totalStock");
// //   print("Difference: $difference");
// //   print("Add/Less Items: ${addLessItems.map((e) => e['description']).toList()}");
// //
// //   await showDialog(
// //     context: context,
// //     builder: (context) {
// //       return StatefulBuilder(
// //         builder: (context, setState) {
// //           return AlertDialog(
// //             shape:
// //             RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
// //             title: Column(
// //               crossAxisAlignment: CrossAxisAlignment.start,
// //               children: [
// //                 Text(item['productName'] ?? '',
// //                     style: const TextStyle(fontWeight: FontWeight.bold)),
// //                 const SizedBox(height: 4),
// //                 Text("Closing Balance: $closingBalance",
// //                     style:
// //                     const TextStyle(fontSize: 14, color: Colors.grey)),
// //               ],
// //             ),
// //             content: SingleChildScrollView(
// //               child: Column(
// //                 mainAxisSize: MainAxisSize.min,
// //                 children: [
// //                   buildStockInputField("Physical Stock:", physicalController,
// //                           () {
// //                         setState(() {
// //                           calculateTotals();
// //                         });
// //                       }),
// //
// //                   const SizedBox(height: 10),
// //
// //                   /// Add new Add/Less item
// //                   ElevatedButton(
// //                     onPressed: () async {
// //                       await _openAddLessDialog(
// //                         context,
// //                         setState,
// //                         addLessItems,
// //                             (value) {
// //                           addLessItems.add(value);
// //                           addLessTotal = addLessItems.fold(
// //                               0.0,
// //                                   (sum, e) =>
// //                               sum + (e['amount'] as num).toDouble());
// //                           calculateTotals();
// //                         },
// //                       );
// //                     },
// //                     child: const Text("Add / Less"),
// //                   ),
// //
// //                   /// Show existing Add/Less items
// //                   if (addLessItems.isNotEmpty)
// //                     Column(
// //                       children: [
// //                         ...addLessItems
// //                             .asMap()
// //                             .entries
// //                             .map((entry) {
// //                           final index = entry.key;
// //                           final e = entry.value;
// //
// //                           return ListTile(
// //                             title:
// //                             Text(e["description"]?.toString() ?? ""),
// //                             subtitle: Text(
// //                                 (e["amount"] ?? 0).toString()),
// //                             trailing: Row(
// //                               mainAxisSize: MainAxisSize.min,
// //                               children: [
// //                                 if ((e["image"] ?? e["image1"]) != null &&
// //                                     (e["image"] ?? e["image1"])
// //                                         .toString()
// //                                         .isNotEmpty)
// //                                   Image.file(
// //                                     File((e["image"] ?? e["image1"])
// //                                         .toString()),
// //                                     width: 40,
// //                                     height: 40,
// //                                     fit: BoxFit.cover,
// //                                   ),
// //
// //                                 /// Edit button
// //                                 IconButton(
// //                                   icon: const Icon(Icons.edit,
// //                                       color: Colors.blue),
// //                                   onPressed: () async {
// //                                     await _openAddLessDialog(
// //                                       context,
// //                                       setState,
// //                                       addLessItems,
// //                                           (value) {
// //                                         addLessItems[index] = value; // ✅ update
// //                                         addLessTotal = addLessItems.fold(
// //                                             0.0,
// //                                                 (sum, e) => sum +
// //                                                 (e['amount'] as num)
// //                                                     .toDouble());
// //                                         calculateTotals();
// //                                       },
// //                                       existingItem: e,
// //                                     );
// //                                   },
// //                                 ),
// //
// //                                 /// Delete button
// //                                 IconButton(
// //                                   icon: const Icon(Icons.delete,
// //                                       color: Colors.red),
// //                                   onPressed: () {
// //                                     setState(() {
// //                                       addLessItems.removeAt(index);
// //                                       addLessTotal = addLessItems.fold(
// //                                           0.0,
// //                                               (sum, e) => sum +
// //                                               (e['amount'] as num)
// //                                                   .toDouble());
// //                                       calculateTotals();
// //                                     });
// //                                   },
// //                                 ),
// //                               ],
// //                             ),
// //                           );
// //                         }),
// //
// //                         Padding(
// //                           padding:
// //                           const EdgeInsets.symmetric(vertical: 8.0),
// //                           child: Row(
// //                             children: [
// //                               const SizedBox(
// //                                   width: 100,
// //                                   child: Text("Total Add/Less")),
// //                               Expanded(
// //                                   child: Text(addLessTotal
// //                                       .toStringAsFixed(2))),
// //                             ],
// //                           ),
// //                         ),
// //                       ],
// //                     ),
// //
// //                   const SizedBox(height: 12),
// //                   Container(
// //                     padding: const EdgeInsets.all(12),
// //                     decoration: BoxDecoration(
// //                         color: Colors.amber,
// //                         borderRadius: BorderRadius.circular(8)),
// //                     child: Column(
// //                       crossAxisAlignment: CrossAxisAlignment.start,
// //                       children: [
// //                         Text("Total Stock: $totalStock",
// //                             style: const TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                                 fontSize: 16)),
// //                         Text("Difference: $difference",
// //                             style: const TextStyle(
// //                                 fontWeight: FontWeight.bold,
// //                                 fontSize: 16)),
// //                       ],
// //                     ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //             actions: [
// //               TextButton(
// //                   onPressed: () => Navigator.pop(context),
// //                   child: const Text("Cancel")),
// //               ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                     backgroundColor: Colors.amber),
// //                 onPressed: () {
// //                   final physical =
// //                       int.tryParse(physicalController.text) ?? 0;
// //                   final totalStock = physical + addLessTotal.toInt();
// //                   final difference = totalStock - closingBalance;
// //
// //                   /// Persist back into item
// //                   item['physicalStock'] = physical;
// //                   item['totalStock'] = totalStock;
// //                   item['difference'] = difference;
// //                   item['addLessList'] = addLessItems;
// //
// //                   if (item['controller'] is TextEditingController) {
// //                     (item['controller'] as TextEditingController)
// //                         .text = totalStock.toString();
// //                   }
// //
// //                   refreshTable();
// //                   Navigator.pop(context);
// //                 },
// //                 child: const Text("Submit"),
// //               ),
// //             ],
// //           );
// //         },
// //       );
// //     },
// //   );
// // }
// //
// // /// === Add/Less Dialog ===
// // Future<void> _openAddLessDialog(
// //     BuildContext context,
// //     void Function(void Function()) setState,
// //     List<Map<String, dynamic>> addLessItems,
// //     Function(Map<String, dynamic>) onItemSaved,
// //     {Map<String, dynamic>? existingItem}) async {
// //   final TextEditingController titleController =
// //   TextEditingController(text: existingItem?['description'] ?? '');
// //   final TextEditingController amountController =
// //   TextEditingController(text: existingItem?['amount']?.toString() ?? '');
// //   String? imagePath = existingItem?['image1'];
// //
// //   await showDialog(
// //     context: context,
// //     builder: (_) => AlertDialog(
// //       shape:
// //       RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
// //       title:
// //       Text(existingItem == null ? "Add / Less" : "Edit Add/Less"),
// //       content: StatefulBuilder(
// //         builder: (context, localSetState) {
// //           return Column(
// //             mainAxisSize: MainAxisSize.min,
// //             children: [
// //               TextField(
// //                   controller: titleController,
// //                   decoration:
// //                   const InputDecoration(labelText: "Title")),
// //               const SizedBox(height: 10),
// //               TextField(
// //                   controller: amountController,
// //                   decoration:
// //                   const InputDecoration(labelText: "Amount"),
// //                   keyboardType: TextInputType.number),
// //               const SizedBox(height: 10),
// //               GestureDetector(
// //                 onTap: () async {
// //                   final picked = await ImagePicker().pickImage(
// //                       source: ImageSource.gallery, imageQuality: 70);
// //                   if (picked != null) {
// //                     localSetState(() {
// //                       imagePath = picked.path;
// //                     });
// //                   }
// //                 },
// //                 child: Container(
// //                   height: 100,
// //                   width: double.infinity,
// //                   color: Colors.grey[300],
// //                   child: imagePath != null && imagePath!.isNotEmpty
// //                       ? Image.file(File(imagePath!), fit: BoxFit.cover)
// //                       : const Center(child: Text("Pick Image")),
// //                 ),
// //               )
// //             ],
// //           );
// //         },
// //       ),
// //       actions: [
// //         TextButton(
// //             onPressed: () => Navigator.pop(context),
// //             child: const Text("Cancel")),
// //         ElevatedButton(
// //           onPressed: () {
// //             final value = {
// //               "OPERATION":
// //               existingItem == null ? "KD" : "KDU", // add vs update
// //               "amount": double.tryParse(amountController.text) ?? 0,
// //               "description": titleController.text,
// //               "CASH_DET_ID": existingItem?["CASH_DET_ID"] ?? 0,
// //               "CASH_SALE_ID": existingItem?["CASH_SALE_ID"] ?? 0,
// //               "image1": imagePath ?? ""
// //             };
// //
// //             setState(() {
// //               onItemSaved(value);
// //             });
// //             Navigator.pop(context);
// //           },
// //           child: Text(existingItem == null ? "Add" : "Update"),
// //         ),
// //       ],
// //     ),
// //   );
// // }
// //
// // /// === Reusable Input ===
// // Widget buildStockInputField(
// //     String label, TextEditingController controller, VoidCallback onChanged) {
// //   return Padding(
// //     padding: const EdgeInsets.symmetric(vertical: 4),
// //     child: Row(
// //       children: [
// //         Expanded(flex: 2, child: Text(label)),
// //         Expanded(
// //           flex: 1,
// //           child: TextField(
// //             controller: controller,
// //             keyboardType: TextInputType.number,
// //             onChanged: (_) => onChanged(),
// //             decoration: InputDecoration(
// //               isDense: true,
// //               contentPadding:
// //               const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
// //               border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(6)),
// //             ),
// //           ),
// //         ),
// //       ],
// //     ),
// //   );
// // }
