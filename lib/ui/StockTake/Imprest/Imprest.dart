import 'dart:convert';
import 'dart:io'; // Make sure you have this import for `File` and `Directory`
import 'dart:math';
import 'package:path_provider/path_provider.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:image_picker/image_picker.dart';
import '../../../constants/constants.dart';
import '../../../controller/ImprestControllers.dart';
import '../../../controller/ProductControllers.dart';
import '../../../models/IMprestPostModel.dart';
import '../../../models/ImprestModelClass.dart';
import '../../../models/StocktakePostModel.dart';
import '../../../services/formater.dart';


class ImprestScreen extends StatefulWidget {
  String? edate;
  String? sdate;
  String? branch_id;
  String? Stock_id;
  late StockTakePostModel? addedlist;
  ImprestScreen(
      {this.addedlist, this.edate, this.sdate, this.branch_id,this.Stock_id, Key? key})
      : super(key: key);

  @override
  State<ImprestScreen> createState() => _ImprestScreenState();
}

class _ImprestScreenState extends State<ImprestScreen> {
  TextEditingController Imprestcontroller = TextEditingController();

  TextEditingController Cashinhandcontroller = TextEditingController();

  TextEditingController billcontroller = TextEditingController();

  TextEditingController ShortExcesscontroller = TextEditingController();

  TextEditingController descriptioncontroller = TextEditingController();

  TextEditingController amountcontroller = TextEditingController();
  List<Map<String, dynamic>> _bills = [];

  List<TextEditingController> controllers = [];
  // In your state class, ensure you're properly tracking both existing and new items
  // List<subdetail> _allSubDetails = []; // Combines existing and new items
  List<FocusNode> focusnode = [];
  final List<Map<String, dynamic>> denominations = [
    {'denomination': 5000, 'count': ''},
    {'denomination': 1000, 'count': ''},
    {'denomination': 500, 'count': ""},
    {'denomination': 100, 'count': ''},
    {'denomination': 50, 'count': ''},
    {'denomination': 20, 'count': ''},
    {'denomination': 10, 'count': ''},
    {'denomination': 5, 'count': ''},
    {'denomination': 2, 'count': ''},
    {'denomination': 1, 'count': ''},
  ];
  final ImprestNode1 = FocusNode();
  final CashinhandNode2 = FocusNode();
  final billNode3 = FocusNode();
  final ShortExcessNode1 = FocusNode();
  final descriptionNode2 = FocusNode();
  final amountNode3 = FocusNode();
  double totalAmount = 0.0;
  List<ImprestModel> Imprestlist = [];
  ImprestModel? Halovera;


  List<subdetail> updatesubdetails = [];
  int imprest_id=0;
  int imprest_detail_id=0;
  // @override
  // void initState() {
  //   super.initState();
  //   print('--- initState called for YourScreenNameState ---'); // Add this
  //   controllers.addAll(
  //     denominations.map((item) =>
  //         TextEditingController(
  //             text: item['count'].toString().padLeft(2, ''))),
  //   );
  //   Imprestcontroller.addListener(() {
  //     _calculateshortexcess();
  //     _calculateGrandTotal();
  //   });
  //   Cashinhandcontroller.addListener(() {
  //     _calculateshortexcess();
  //     _calculateGrandTotal();
  //   });
  //   ShortExcesscontroller.addListener(() {
  //     _calculateshortexcess();
  //     _calculateGrandTotal();
  //   });
  //   focusnode.addAll(
  //     List.generate(denominations.length, (index) => FocusNode()),
  //   );
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //
  //     print('--- addPostFrameCallback triggered ---'); // Add this
  //     // 1. Load Imprest list if sdate/edate are provided
  //     if (widget.sdate != null &&
  //         widget.sdate.toString().trim().isNotEmpty &&
  //         widget.edate != null &&
  //         widget.edate.toString().trim().isNotEmpty) {
  //       Imprestlist = await Provider.of<ImprestControllers>(context, listen: false)
  //           .getImprestlist(
  //         branch_id: widget.branch_id,
  //         edate: widget.edate,
  //         sdate: widget.sdate,
  //       );
  //       print('Imprestlist API called'); // Add this
  //     }
  //     Halovera =  await Provider.of<ImprestControllers>(context, listen: false)
  //         .getImprestMasterlist(stock_id: int.parse(widget.Stock_id.toString()));
  //     // 2. Load Halovera
  //     print('Halovera API call initiated...'); // Add this
  //
  //     print('Halovera API call finished. Halovera.length: ${Halovera.length}'); // Add this
  //
  //     if (Halovera.isNotEmpty) {
  //       // 3. Process items before calling setState
  //       print('Processing Halovera items...'); // Add this
  //       List<Map<String, dynamic>> tempBills = [];
  //       List<subdetail> tempDetails = [];
  //
  //       if (Halovera.first.items != null) {
  //         List<Map<String, dynamic>> tempBills = [];
  //         List<subdetail> tempDetails = [];
  //
  //         for (var item in Halovera.first.items!) {
  //           File? imageFile; // Declare imageFile inside the loop for each item
  //
  //           // Image decoding logic
  //           // This try-catch block is good for handling potential errors during base64 decoding or file writing.
  //           try {
  //             final rawBase64 = item.base64image; // Get base64 string directly
  //             if (rawBase64 != null && rawBase64.isNotEmpty) {
  //               final normalizedBase64 = base64.normalize(
  //                 rawBase64.replaceAll('\n', '').replaceAll('\r', '').trim(),
  //               );
  //               final bytes = base64Decode(normalizedBase64);
  //
  //               final dir = await getTemporaryDirectory();
  //               final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png');
  //               await file.writeAsBytes(bytes);
  //               imageFile = file; // Assign the created File to imageFile
  //             }
  //           } catch (e) {
  //             print("Base64 decoding or file writing error for item: ${item.description} - $e");
  //             // Optionally, set a default image or flag for error if needed
  //           }
  //
  //           // Add to tempBills
  //           tempBills.add({
  //             'description': item.description ?? 'N/A', // Null-aware default
  //             'amount': item.amount ?? 0, // Null-aware default
  //             'image': imageFile, // Use the potentially decoded imageFile
  //           });
  //
  //           // Add to tempDetails
  //           tempDetails.add(subdetail(
  //             oPERATION: "KIDU", // Assuming "KIDU" is a constant operation type
  //             amount: int.tryParse(item.amount.toString()), // Safely parse amount
  //             description: item.description ?? 'No Description', // Null-aware default
  //             imprestDetId: item.imprestDetId,
  //             imprestId: item.imprestId,
  //             base64image: item.base64image, // Keep the original base64 string
  //           ));
  //         }
  //         //               tempBills.add({
  //         //                 'description': item.description ?? 'N/A',
  //         //                 'amount': item.amount ?? 0,
  //         //                 'image': imageFile,
  //         //               });
  //         //
  //         //               tempDetails.add(subdetail(
  //         //                 oPERATION: "KIDU",
  //         //                 amount: int.tryParse(item.amount.toString()),
  //         //                 description: item.description ?? 'No Description',
  //         //                 imprestDetId: item.imprestDetId,
  //         //                 imprestId: item.imprestId,
  //         //                 base64image: item.base64image,
  //         //               ));
  //         // }
  //         // for (var item in Halovera.first.items!) {
  //         //   // ... your existing for loop content
  //         //               File? imageFile;
  //         //
  //         //               try {
  //         //                 final rawBase64 = item.base64image ?? '';
  //         //
  //         //                 // 🔁 Normalize and decode base64 to bytes
  //         //                 final normalizedBase64 = base64.normalize(
  //         //                   rawBase64.replaceAll('\n', '').replaceAll('\r', '').trim(),
  //         //                 );
  //         //                 final bytes = base64Decode(normalizedBase64);
  //         //
  //         //                 // 💾 Save bytes to temporary file
  //         //                 final dir = await getTemporaryDirectory();
  //         //                 final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png');
  //         //                 await file.writeAsBytes(bytes);
  //         //
  //         //                 imageFile = file;
  //         //               } catch (e) {
  //         //                 print("Base64 error: $e");
  //         //               }
  //         //               tempBills.add({
  //         //                 'description': item.description ?? 'N/A',
  //         //                 'amount': item.amount ?? 0,
  //         //                 'image': imageFile,
  //         //               });
  //         //
  //         //               tempDetails.add(subdetail(
  //         //                 oPERATION: "KIDU",
  //         //                 amount: int.tryParse(item.amount.toString()),
  //         //                 description: item.description ?? 'No Description',
  //         //                 imprestDetId: item.imprestDetId,
  //         //                 imprestId: item.imprestId,
  //         //                 base64image: item.base64image,
  //         //               ));
  //         // }
  //       }
  //
  //             // 4. Finally, update the UI
  //             setState(() {
  //               Imprestcontroller.text = Halovera.first.imprestBalance ?? '';
  //               Cashinhandcontroller.text = Halovera.first.cashinhand ?? '';
  //
  //               _bills = tempBills;
  //               updatesubdetails = tempDetails;
  //
  //               imprest_id = int.tryParse(Halovera.first.items?.first.imprestId.toString() ?? "0") ?? 0;
  //               imprest_detail_id = int.tryParse(Halovera.first.items?.first.imprestDetId.toString() ?? "0") ?? 0;
  //
  //               ShortExcesscontroller.text = _calculateshortexcess().toString();
  //               amountcontroller.text = _calculateshortexcess().toString();
  //             });
  //     } else {
  //       print('Halovera is empty.'); // Add this
  //     }
  //   });
  // }
  // @override
  // void initState() {
  //   super.initState();
  //   controllers.addAll(
  //     denominations.map((item) =>
  //         TextEditingController(
  //             text: item['count'].toString().padLeft(2, ''))),
  //   );
  //   Imprestcontroller.addListener(() {
  //     _calculateshortexcess();
  //     _calculateGrandTotal();
  //
  //
  //   });
  //   Cashinhandcontroller.addListener(() {
  //     _calculateshortexcess();
  //     _calculateGrandTotal();
  //
  //   });
  //   ShortExcesscontroller.addListener(() {
  //     _calculateshortexcess();
  //     _calculateGrandTotal();
  //
  //
  //
  //   });
  //   focusnode.addAll(
  //     List.generate(denominations.length, (index) => FocusNode()),
  //   );
  //   // Ensure this whole block is inside an `async` function, like initState() or a dedicated fetchData() method.
  //
  //
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //
  //
  //     // 2. Load Halovera
  //     Halovera = await Provider.of<ImprestControllers>(context, listen: true)
  //         .getImprestMasterlist(stock_id: int.parse(widget.Stock_id.toString())).whenComplete(() => () async {
  //       for (var item in Halovera.first.items!) { // Iterate over the actual items list
  //         File? imageFile; // Declare imageFile for each item
  //         List<Map<String, dynamic>> tempBills = [];
  //         List<subdetail> tempDetails = [];
  //         // Re-enabled and corrected try-catch for image decoding/saving
  //         try {
  //           final rawBase64 = item.base64image;
  //           if (rawBase64 != null && rawBase64.isNotEmpty) {
  //             final normalizedBase64 = base64.normalize(
  //               rawBase64.replaceAll('\n', '').replaceAll('\r', '').trim(),
  //             );
  //             final bytes = base64Decode(normalizedBase64);
  //
  //             final dir = await getTemporaryDirectory();
  //             final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png');
  //             await file.writeAsBytes(bytes);
  //             imageFile = file;
  //             tempBills.add({
  //               'description': item.description ?? 'N/A',
  //               'amount': item.amount ?? 0, // Ensure amount is numeric (e.g., int or double)
  //               'image': imageFile,
  //             });
  //
  //             tempDetails.add(subdetail(
  //               oPERATION: "KIDU",
  //               amount: int.tryParse(item.amount.toString()),
  //               description: item.description ?? 'No Description',
  //               imprestDetId: item.imprestDetId,
  //               imprestId: item.imprestId,
  //               base64image: item.base64image,
  //             ));
  //           }
  //         } catch (e) {
  //           print("Base64 decoding or file writing error for item: ${item.description ?? 'Unknown'} - $e");
  //           // Consider logging to a crash reporting tool or setting a default/placeholder image
  //         }
  //
  //
  //       }
  //     });
  //
  //     if (Halovera.isNotEmpty) {
  //       // 3. Process items before calling setState
  //       List<Map<String, dynamic>> tempBills = [];
  //       List<subdetail> tempDetails = [];
  //
  //       // Ensure items is not null before proceeding
  //       if (Halovera.first.items != null) {
  //
  //         for (var item in Halovera.first.items!) { // Iterate over the actual items list
  //           File? imageFile; // Declare imageFile for each item
  //
  //           // Re-enabled and corrected try-catch for image decoding/saving
  //           try {
  //             final rawBase64 = item.base64image;
  //             if (rawBase64 != null && rawBase64.isNotEmpty) {
  //               final normalizedBase64 = base64.normalize(
  //                 rawBase64.replaceAll('\n', '').replaceAll('\r', '').trim(),
  //               );
  //               final bytes = base64Decode(normalizedBase64);
  //
  //               final dir = await getTemporaryDirectory();
  //               final file = File('${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png');
  //               await file.writeAsBytes(bytes);
  //               imageFile = file;
  //               tempBills.add({
  //                 'description': item.description ?? 'N/A',
  //                 'amount': item.amount ?? 0, // Ensure amount is numeric (e.g., int or double)
  //                 'image': imageFile,
  //               });
  //
  //               tempDetails.add(subdetail(
  //                 oPERATION: "KIDU",
  //                 amount: int.tryParse(item.amount.toString()),
  //                 description: item.description ?? 'No Description',
  //                 imprestDetId: item.imprestDetId,
  //                 imprestId: item.imprestId,
  //                 base64image: item.base64image,
  //               ));
  //             }
  //           } catch (e) {
  //             print("Base64 decoding or file writing error for item: ${item.description ?? 'Unknown'} - $e");
  //             // Consider logging to a crash reporting tool or setting a default/placeholder image
  //           }
  //
  //
  //         }
  //       }
  //
  //       // 4. Finally, update the UI
  //       setState(() {
  //         Imprestcontroller.text = Halovera.first.imprestBalance ?? '';
  //         Cashinhandcontroller.text = Halovera.first.cashinhand ?? '';
  //
  //         _bills = tempBills;
  //         updatesubdetails = tempDetails;
  //
  //         imprest_id = int.tryParse(Halovera.first.items?.first.imprestId.toString() ?? "0") ?? 0;
  //         imprest_detail_id = int.tryParse(Halovera.first.items?.first.imprestDetId.toString() ?? "0") ?? 0;
  //
  //         ShortExcesscontroller.text = _calculateshortexcess().toString();
  //         amountcontroller.text = _calculateshortexcess().toString();
  //       });
  //     }
  //   });
  // }
  @override
  void initState() {
    super.initState();

    // Initialize controllers
      controllers.addAll(
        denominations.map((item) =>
            TextEditingController(
                text: item['count'].toString().padLeft(2, ''))),
      );

        focusnode = List.generate(denominations.length, (index) => FocusNode());

    // Set up listeners
    Imprestcontroller.addListener(_updateCalculations);
    Cashinhandcontroller.addListener(_updateCalculations);
    ShortExcesscontroller.addListener(_updateCalculations);

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      List<Map<String, dynamic>> tempBills = [];
      final tempDetails = <subdetail>[];
      try {
        Halovera = await Provider.of<ImprestControllers>(context, listen: false)
            .getImprestMasterlist(Stock_id: int.parse(widget.Stock_id.toString()));

        print("🟡 Halovera Loaded: ${Halovera?.toJson()}"); // Add this to see the full response

        if (Halovera != null) {
          // Set imprest_id from the master record, not from items
          imprest_id = Halovera!.imprestId ?? 0;

          if (Halovera!.items != null && Halovera!.items!.isNotEmpty) {
            for (var item in Halovera!.items!) {
              File? imageFile;

              try {
                final rawBase64 = item.base64image;
                if (rawBase64 != null && rawBase64.isNotEmpty) {
                  final normalizedBase64 = base64.normalize(
                    rawBase64.replaceAll('\n', '').replaceAll('\r', '').trim(),
                  );

                  final bytes = base64Decode(normalizedBase64);
                  print("✅ Decoded Base64 bytes length: ${bytes.length}");

                  final dir = await getTemporaryDirectory();
                  final filePath = '${dir.path}/${DateTime.now().millisecondsSinceEpoch}.png';
                  final file = File(filePath);
                  await file.writeAsBytes(bytes);
                  imageFile = file;

                  final exists = await file.exists();
                  print("📁 Image file created at: $filePath, exists: $exists");
                } else {
                  print("⚠️ Base64 image is null or empty for item: ${item.description}");
                }
              } catch (e) {
                debugPrint("❌ Image processing error: $e");
              }

              tempBills.add({
                'description': item.description ?? '',
                'amount': item.amount ?? 0,
                'image': imageFile,
                'base64image': item.base64image, // Make sure to preserve original base64
              });

              tempDetails.add(subdetail(
                oPERATION: "KIDU",
                amount: int.tryParse(item.amount?.toString() ?? '0'),
                description: item.description ?? 'No Description',
                imprestDetId: item.imprestDetId,
                imprestId: item.imprestId,
                base64image: item.base64image,
              ));
            }

            // Set imprest_detail_id from the first item if available
            imprest_detail_id = Halovera!.items!.first.imprestDetId ?? 0;
          }

          if (mounted) {
            setState(() {
              Imprestcontroller.text = Halovera!.imprestBalance ?? '';
              Cashinhandcontroller.text = Halovera!.cashinhand ?? '';
              _bills = tempBills;
              updatesubdetails = tempDetails;

              // Debug prints to verify IDs
              print("🟢 imprest_id set to: $imprest_id");
              print("🟢 imprest_detail_id set to: $imprest_detail_id");

              ShortExcesscontroller.text = _calculateshortexcess().toString();
              amountcontroller.text = _calculateshortexcess().toString();
            });
          }
        }
      } catch (e) {
        print("❌ Error loading imprest data: $e");
      }
    });
  }

  void _updateCalculations() {
    if (mounted) {
      setState(() {
        _calculateshortexcess();
        _calculateGrandTotal();
      });
    }
  }



  File? _image;
  final ImagePicker _picker = ImagePicker();
  String? _base64Image;
  Future<void> _pickImageForIndex(int index) async {
    final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();
      final imageFile = File(pickedFile.path);
      final base64Image = base64Encode(bytes);

      setState(() {
        // Update both the visual representation and data model
        _bills[index]['image'] = imageFile;
        _bills[index]['base64image'] = base64Image;

        // Update the corresponding subdetail item
        // if (index < _allSubDetails.length) {
        //   _allSubDetails[index] = _allSubDetails[index].copyWith(
        //     base64image: base64Image,
        //   );
        // }
      });
    }
  }

  int _calculateTotal(int denomination, int index, String value) {
    int count = int.tryParse(value) ?? 0; // Convert value to int
    denominations[index]['count'] = count; // Update count
    return denomination * count; // Multiply denomination by count
  }
  int _sumshortexcess() {
    int total = 0;
    for (var bill in _bills) {
      int value = int.tryParse(bill['amount'].toString()) ?? 0;
      if (value > 0) {
        total += (-value);
      }
    }
    return total;
  }

  int _calculateshortexcess() {
    double imprest = double.tryParse(Imprestcontroller.text) ?? 0.0;
    double cashinhand = double.tryParse(Cashinhandcontroller.text) ?? 0.0;
    int billsTotal = _sumshortexcess();

    double totalAmount = imprest - ((-billsTotal) + (cashinhand));
    ShortExcesscontroller.text = totalAmount.toStringAsFixed(2);

    return totalAmount.toInt();
  }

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

  int _calculateGrandTotal() {
    int total = 0;
    for (int i = 0; i < denominations.length; i++) {
      int count = int.tryParse(controllers[i].text) ?? 0;
      int denomination = denominations[i]['denomination'];
      total += count * denomination;
    }
    return total;
  }

  String fromDate = "";
  String toDate = "";

  void _showDenominationDialog() {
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
                      ...denominations
                          .asMap()
                          .entries
                          .map((entry) {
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
                    Cashinhandcontroller.text =
                        _calculateGrandTotal().toString();
                    ShortExcesscontroller.text =
                        _calculateshortexcess().toString();
                    amountcontroller.text=_sumshortexcess().toString();
                    Navigator.pop(context, ImprestScreen());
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery
        .of(context)
        .size;
    return Scaffold(
      resizeToAvoidBottomInset: false,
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

        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        title: const Text(
          "Imprest",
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
                    SizedBox(height: 40,),
                    Container(
                        height: 35,
                        width: size.width * 0.9,
                        // padding:const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: ConstColors.amber,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            "Imprest",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                                fontFamily: 'Assistant-VariableFont_wght.ttf'),
                          ),
                        )),

                    SizedBox(height: 40,),
                    Container(
                      height: 450,
                      width: 280,
                      padding: const EdgeInsets.all(8.0),
                      margin: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: SingleChildScrollView(
                        child: StatefulBuilder(builder: (context, ar) {
                          return Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              //imprest
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                      flex: 4,
                                      child: _buildOutput2Column(
                                          label: 'Imprest')),
                                  Expanded(
                                      flex: 1,
                                      child: SizedBox()),
                                  Expanded(
                                      flex: 5,
                                      child: _pertonpercentagerow(
                                          focusnode: ImprestNode1,
                                          nextFocusNode: CashinhandNode2,
                                          label: '',
                                          controller1: Imprestcontroller,
                                          isread1: false,
                                          onChanged: (value) {
                                            setState(() {
                                              _calculateshortexcess();
                                            });
                                          },
                                          keyboardtype: TextInputType.phone)),
                                  SizedBox(width: 10),
                                  SizedBox(width: 25),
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
                                    child: _buildOutput2Column(
                                        label: 'Cash In Hand'),
                                  ),

                                  Expanded(flex: 1, child: SizedBox()),
                                  Expanded(
                                    flex: 5,
                                    child: InkWell( // <--- Wrap with InkWell for tapping
                                      onTap: () async { // Make onTap async
                                        controllers = List.generate(
                                          denominations.length,
                                              (_) =>
                                              TextEditingController(text: ''),
                                        );
                                        _showDenominationDialog();

                                        // This setState is crucial to rebuild the AlertDialog's content
                                        // including the _pertonpercentagerow which will now display the updated controller1.text
                                        setState(() {
                                          _calculateshortexcess();
                                          print(
                                              "CashInHand updated to: ${Cashinhandcontroller
                                                  .text}");
                                        });
                                      },
                                      child: AbsorbPointer( // <--- Use AbsorbPointer to prevent TextField from being directly edited
                                        absorbing: true,
                                        // This absorbs all pointer events, letting InkWell handle them
                                        child: _pertonpercentagerow(
                                          label: '',
                                          controller1: Cashinhandcontroller,
                                          focusnode: CashinhandNode2,
                                          nextFocusNode: billNode3,
                                          isread1: true,
                                          onChanged: (value) {
                                            setState(() {
                                              _calculateshortexcess();
                                            });
                                          },
                                          keyboardtype: TextInputType.phone,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  SizedBox(width: 25),
                                ],
                              ),
                              const SizedBox(height: 10),
                              // ListView.builder(
                              //   itemCount: _bills.length,
                              //   shrinkWrap: true,
                              //   itemBuilder: (context, index) {
                              //     final bill = _bills[index];
                              //     print("DDDDDDDDDDDDDD$bill");
                              //     return ListTile(
                              //       title: Text(bill['description']),
                              //       subtitle: Text("Amount: ${bill['amount']}"),
                              //       trailing: bill['image'] != null
                              //           ? Image.file(bill['image'], width: 40, height: 40, fit: BoxFit.cover)
                              //           : Icon(Icons.image),
                              //     );
                              //   },
                              // ),

                              ..._bills
                                  .asMap()
                                  .entries
                                  .map((entry) {
                                final index = entry.key;
                                final bill = entry.value;
                                totalAmount = _bills.fold(0.0, (sum, bill) {
                                  final double amount =
                                      double.tryParse(
                                          bill['amount'].toString()) ??
                                          0.0;
                                  return sum + amount;
                                });

                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SizedBox(width: 10),

                                      // Description column wrapped in InkWell
                                      Expanded(
                                        flex: 4,
                                        child: _buildOutput2Column(
                                          label: "${bill['description']}",
                                        ),
                                      ),

                                      SizedBox(width: 6),

                                      // Percentage row
                                      Expanded(
                                        flex: 5,
                                        child: Container(
                                          alignment: Alignment.center,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 4.0),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: Colors.grey),
                                            borderRadius:
                                            BorderRadius.circular(4.0),
                                          ),
                                          child: Text(
                                            ValueFormatter.formatPrice(
                                              double.tryParse(
                                                  "${bill['amount']}") ??
                                                  0.0,
                                            ),
                                            textAlign: TextAlign.center,
                                            style: const TextStyle(
                                              fontSize: 16.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 2),


                                      SizedBox(width: 2),
                                      SizedBox(
                                        width: 24, // Adjust size as needed
                                        height: 24, // Adjust size as needed
                                        child: InkWell(
                                          onTap: () {
                                            setState(() {
                                              _bills.removeAt(index);
                                              _sumshortexcess();
                                              _calculateshortexcess();
                                            });
                                          },
                                          child: Icon(Icons.delete),
                                        ),
                                      ),
                                      SizedBox(width: 2,),
                                      SizedBox(
                                        width: 24,
                                        height: 24,
                                        child: Material(
                                          color: Colors.transparent, // Ensures ripple shows only on icon/image
                                          child: InkWell(
                                            onTap: () => _pickImageForIndex(index),
                                            child: bill['image'] != null
                                                ? ClipRRect( // Optional: to avoid overflow of image corners
                                              borderRadius: BorderRadius.circular(4),
                                              child: Image.file(
                                                bill['image'],
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                                : Icon(Icons.image, size: 20),
                                          ),
                                        ),
                                      ),


                                    ],
                                  ),
                                );
                              }),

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
                                        builder: (context) =>
                                            Dialog(
                                              shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                  BorderRadius.circular(22)),
                                              surfaceTintColor: ConstColors
                                                  .white,
                                              child: Container(
                                                decoration: BoxDecoration(
                                                  color: ConstColors.white,
                                                  borderRadius:
                                                  BorderRadius.circular(22),
                                                ),
                                                child: Column(
                                                  mainAxisSize: MainAxisSize
                                                      .min,
                                                  crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                                  children: [
                                                    // Custom header with background color
                                                    Container(
                                                      padding: const EdgeInsets
                                                          .all(12),
                                                      decoration: BoxDecoration(
                                                        color: ConstColors
                                                            .amber,
                                                        borderRadius:
                                                        const BorderRadius.only(
                                                          topLeft: Radius
                                                              .circular(22),
                                                          topRight: Radius
                                                              .circular(22),
                                                        ),
                                                      ),
                                                      child: const Text(
                                                        'Add Expense',
                                                        style: TextStyle(
                                                          fontWeight: FontWeight
                                                              .w500,
                                                          fontSize: 20,
                                                          color: Colors.black,
                                                          fontFamily: "assistant",
                                                        ),
                                                        textAlign: TextAlign
                                                            .center,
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
                                                              descriptioncontroller,
                                                              isread1: false,
                                                              keyboardtype:
                                                              TextInputType
                                                                  .text,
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
                                                                amountcontroller,
                                                                isread1: false,
                                                                onChanged: (
                                                                    value) {
                                                                  setState(() {
                                                                    _calculateshortexcess();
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
                                                            const EdgeInsets
                                                                .all(
                                                                8.0),
                                                            child: ElevatedButton(
                                                              style: ElevatedButton
                                                                  .styleFrom(
                                                                backgroundColor:
                                                                ConstColors
                                                                    .amber,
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

                                                                onPressed: () {
                                                                  setState(() {
                                                                    // Add to visual list
                                                                    _bills.add({
                                                                      'description': descriptioncontroller.text,
                                                                      'amount': amountcontroller.text,
                                                                      'image': _base64Image,
                                                                      'base64image': _base64Image,
                                                                    });

                                                                    // Add to data model
                                                                    updatesubdetails.add(subdetail(
                                                                      oPERATION: "KID",
                                                                      amount: int.tryParse(amountcontroller.text) ?? 0,
                                                                      description: descriptioncontroller.text,
                                                                      base64image: _base64Image,
                                                                      imprestId: imprest_id,
                                                                    ));

                                                                    _calculateshortexcess();
                                                                    descriptioncontroller.clear();
                                                                    amountcontroller.clear();
                                                                    _base64Image = null;
                                                                  });
                                                                  Navigator.pop(context);
                                                                },

                                                              child: const Text(
                                                                'Add',
                                                                style: TextStyle(
                                                                    fontSize: 12,
                                                                    fontWeight:
                                                                    FontWeight
                                                                        .w700,
                                                                    color: ConstColors
                                                                        .black,
                                                                    fontFamily:
                                                                    'Assistant'),
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                            width: 10),
                                                        // Spacing between buttons
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  context),
                                                          child: const Text(
                                                              "Cancel"),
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
                                    child: Container(
                                      alignment: Alignment.center,
                                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                                      decoration: BoxDecoration(
                                        border: Border.all(color: Colors.grey),
                                        borderRadius: BorderRadius.circular(4.0),
                                      ),
                                      child: TextField(
                                        controller: ShortExcesscontroller,
                                        readOnly: true,
                                        textAlign: TextAlign.center,
                                        // keyboardType: TextInputType.numberWithOptions(decimal: true),
                                        style: const TextStyle(
                                          fontSize: 16.0,
                                        ),
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          contentPadding: EdgeInsets.symmetric(vertical: 4.0),
                                          isDense: true,
                                        ),
                                      ),
                                    ),
                                  ),

                                  // Expanded(
                                  //   flex: 5,
                                  //   child: Container(
                                  //     alignment: Alignment.center,
                                  //     padding:
                                  //     const EdgeInsets.symmetric(vertical: 4.0),
                                  //     decoration: BoxDecoration(
                                  //       border: Border.all(color: Colors.grey),
                                  //       borderRadius: BorderRadius.circular(
                                  //           4.0),
                                  //     ),
                                  //     child: Consumer(
                                  //       builder: (ar,context,child) {
                                  //         return Text(
                                  //           ValueFormatter.formatPrice(
                                  //             double.tryParse(
                                  //                 ShortExcesscontroller.text) ??
                                  //                 0.0,
                                  //           ),
                                  //           textAlign: TextAlign.center,
                                  //           style: const TextStyle(
                                  //             fontSize: 16.0,
                                  //           ),
                                  //         );
                                  //       }
                                  //     ),
                                  //   ),
                                  // ),
                                  SizedBox(
                                    width: 25,
                                  ),
                                ],
                              ),
                              // SizedBox(height: 8,),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: buildSubmitOrUpdateButton(
                                    context: context,
                                    billsData: _bills,

                                    shortExcessController: ShortExcesscontroller,
                                    imprestController: Imprestcontroller,
                                    cashinhandController: Cashinhandcontroller,
                                    stockId: widget.Stock_id.toString(),
                                    updatesubdetails: updatesubdetails,

                                    imprestid: imprest_id,
                                    imprestdetail_id: imprest_detail_id
                                  // Pass the calculated total amount
                                ),
                              ),
                              // buildSubmitOrUpdateButton(description: _bills['description'],amount: _bills['amount']),
                            ],
                          );
                        }),
                      ),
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
              fontSize: 10,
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
  Widget buildSubmitOrUpdateButton({
    required BuildContext context,
    required List<Map<String, dynamic>> billsData,
    required TextEditingController imprestController,
    required TextEditingController shortExcessController,
    required TextEditingController cashinhandController,
    required String stockId,
    required List<subdetail> updatesubdetails,
    required imprestid,
    required imprestdetail_id
  }) {
    if (widget.branch_id != null &&
        widget.branch_id.toString().trim().isNotEmpty &&
        widget.sdate != null &&
        widget.edate != null) {
      // Submit case remains the same
      return Center(
        child: Container(
          height: 45,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ConstColors.amber,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(horizontal: 40),
              ),
              onPressed: () async {
                final List<subdetail> detailsItems = billsData.map((bill) {
                  String base64Image = '';
                  if (bill['image'] != null && bill['image'] is File) {
                    base64Image = base64Encode((bill['image'] as File).readAsBytesSync());
                  }
                  return subdetail(
                    oPERATION: "KID",
                    amount: int.tryParse(bill['amount'] ?? ''),
                    description: bill['description'] ?? 'No Description',
                    base64image: base64Image,
                  );
                }).toList();

                final stockTake = IMprestPostmodel(
                  masterOperation: 0,
                  items: [
                    ImprestItems(
                      oPERATION: "KI",
                      imprestBalance: imprestController.text,
                      difference: shortExcessController.text,
                      cashInHand: cashinhandController.text,
                      stockId: stockId,
                      detailsitems: detailsItems,
                    )
                  ],
                );

                await ProductsController().postImprest(stockTake, context);
              },
              child: const Text('Submit', style: TextStyle(color: ConstColors.black)),
            ),
          ),
        ),
      );
    } else {
      // Update case - with proper handling of existing and new items
      return Center(
        child: Container(
          height: 45,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: ConstColors.amber,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                padding: const EdgeInsets.symmetric(horizontal: 40),
              ),
              onPressed: () async {
                // Separate existing and new items
                final List<subdetail> existingItems = [];
                final List<subdetail> newItems = [];

                for (var bill in billsData) {
                  // Check if this bill corresponds to an existing item
                  final existingItem = updatesubdetails.firstWhere(
                        (item) => item.description == bill['description'],
                    orElse: () => subdetail(), // Return empty if not found
                  );

                  String base64Image = '';
                  if (bill['image'] != null && bill['image'] is File) {
                    base64Image = base64Encode((bill['image'] as File).readAsBytesSync());
                  } else if (bill['base64image'] != null) {
                    base64Image = bill['base64image'];
                  }

                  if (existingItem.imprestDetId != null) {
                    // This is an existing item - mark for update
                    existingItems.add(subdetail(
                      oPERATION: "KIDU",
                      amount: int.tryParse(bill['amount']?.toString() ?? '0'),
                      description: bill['description'] ?? 'No Description',
                      base64image: base64Image,
                      imprestId: imprestid,
                      imprestDetId: existingItem.imprestDetId,
                    ));
                  } else {
                    // This is a new item - mark for create
                    newItems.add(subdetail(
                      oPERATION: "KID",
                      amount: int.tryParse(bill['amount']?.toString() ?? '0'),
                      description: bill['description'] ?? 'No Description',
                      base64image: base64Image,
                      imprestId: imprestid,
                    ));
                  }
                }

                // Combine all items
                final allDetails = [...existingItems, ...newItems];

                // Debug print
                print("🚀 Corrected update payload:");
                print(jsonEncode(allDetails.map((d) => {
                  'operation': d.oPERATION,
                  'description': d.description,
                  'amount': d.amount,
                  'imprestId': d.imprestId,
                  'imprestDetId': d.imprestDetId,
                  'hasImage': d.base64image != null && d.base64image!.isNotEmpty
                }).toList()));

                final stockTake = IMprestPostmodel(
                  masterOperation: 0,
                  items: [
                    ImprestItems(
                      oPERATION: "KIU",
                      stockId: stockId,
                      imprestBalance: imprestController.text,
                      difference: shortExcessController.text,
                      cashInHand: cashinhandController.text,
                      imprestId: imprestid, // Make sure to include imprestId here
                      detailsitems: allDetails,
                    )
                  ],
                );

                await ProductsController().postImprest(stockTake, context);
              },
              child: const Text('Update', style: TextStyle(color: Colors.black)),
            ),
          ),
        ),
      );
    }
  }

  //
  // Widget buildSubmitOrUpdateButton({
  //   required BuildContext context,
  //   required List<Map<String, dynamic>> billsData, // This is your _bills list
  //   required TextEditingController imprestController, // Renamed for clarity
  //   required TextEditingController shortExcessController, // Renamed for clarity
  //   required TextEditingController cashinhandController, // Renamed for clarity
  //   required String stockId, // Corresponds to widget.Stock_id
  //   required List<subdetail> updatesubdetails,
  //   required imprestid,
  //   required imprestdetail_id
  // }) {
  //   if (
  //   widget.branch_id != null &&
  //       widget.branch_id.toString().trim().isNotEmpty &&
  //       widget.sdate != null &&
  //       widget.edate != null) {
  //     return Center(
  //       child: Container(
  //         height: 45,
  //         child: Padding(
  //           padding: const EdgeInsets.all(8.0),
  //           child: ElevatedButton(
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: ConstColors.amber,
  //               shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(10)),
  //               padding: const EdgeInsets.symmetric(horizontal: 40),
  //             ),
  //             onPressed: () async {
  //               // Map the billsData to subdetail items
  //               final List<subdetail> detailsItems = billsData.map((bill) {
  //                 String base64Image = '';
  //
  //                 if (bill['image'] != null && bill['image'] is File) {
  //                   base64Image = base64Encode((bill['image'] as File).readAsBytesSync());
  //                 }
  //
  //                 return subdetail(
  //                   oPERATION: "KID",
  //                   amount: int.tryParse(bill['amount'] ?? ''),
  //                   description: bill['description'] ?? 'No Description',
  //                   base64image: base64Image,
  //                   //imprestId: imprestid,
  //                 );
  //               }).toList();
  //               // final List<subdetail> detailsItems = billsData.map((bill) {
  //               //   return subdetail(
  //               //     oPERATION: "KID",
  //               //     // Assuming this is constant for all details
  //               //     amount: int.tryParse(bill['amount'] ?? ""),
  //               //
  //               //     // Provide a default if null
  //               //     description: bill['description'] ??
  //               //         'No Description', // Provide a default if null
  //               //     base64image:bill['image'] ??
  //               //         'No Description',
  //               //     // imprestDetId: "",
  //               //     imprestId: imprestid,
  //               //   );
  //               // }).toList();
  //
  //               final stockTake = IMprestPostmodel(
  //                 masterOperation: 0,
  //                 items: [
  //                   ImprestItems(
  //                     oPERATION: "KI",
  //                     // Assuming this is constant
  //                     imprestBalance: imprestController.text,
  //                     difference: shortExcessController.text,
  //                     cashInHand: cashinhandController.text,
  //                     stockId: stockId,
  //                     detailsitems: detailsItems, // Use the mapped details
  //                   )
  //                 ],
  //               );
  //
  //               await ProductsController().postImprest(stockTake, context);
  //             },
  //             child: const Text(
  //                 'Submit', style: TextStyle(color: ConstColors.black)),
  //           ),
  //         ),
  //       ),
  //     );
  //   }else {
  //     return Center(
  //       child: Container(
  //         height: 45,
  //         child: Padding(
  //           padding: const EdgeInsets.all(8.0),
  //           child: ElevatedButton(
  //             style: ElevatedButton.styleFrom(
  //               backgroundColor: ConstColors.amber,
  //               shape: RoundedRectangleBorder(
  //                   borderRadius: BorderRadius.circular(10)),
  //               padding: const EdgeInsets.symmetric(horizontal: 40),
  //             ),
  //             onPressed: () async {
  //               // final List<subdetail> detailsItemsupdate = billsData.map((bill) {
  //               //   String base64Image = '';
  //               //   if (bill['image'] != null && bill['image'] is File) {
  //               //     base64Image = base64Encode((bill['image'] as File).readAsBytesSync());
  //               //   }
  //               //   return subdetail(
  //               //       oPERATION: "KIDU",
  //               //       amount: bill['amount'] is int
  //               //           ? bill['amount']
  //               //           : int.tryParse(bill['amount']?.toString() ?? '0'),
  //               //       description: bill['description'] ?? 'No Description',
  //               //       base64image: base64Image,
  //               //       imprestId: imprestid,
  //               //       imprestDetId: imprest_detail_id
  //               //   );
  //               // }).toList();
  //               // final List<subdetail> detailsfornew = billsData.map((bill) {
  //               //   String base64Image = '';
  //               //
  //               //   if (bill['image'] != null && bill['image'] is File) {
  //               //     base64Image = base64Encode((bill['image'] as File).readAsBytesSync());
  //               //   }
  //               //
  //               //   return subdetail(
  //               //     oPERATION: "KID",
  //               //     amount: bill['amount'] is int
  //               //         ? bill['amount']
  //               //         : int.tryParse(bill['amount']?.toString() ?? '0'),
  //               //     description: bill['description'] ?? 'No Description',
  //               //     base64image: base64Image,
  //               //     imprestId: imprestid,
  //               //
  //               //   );
  //               // }).toList();
  //                 final stockTake = IMprestPostmodel(
  //                   masterOperation: 0,
  //                   items: [
  //                     ImprestItems(
  //                       oPERATION: "KIU",
  //                       stockId: stockId,
  //                       imprestBalance: imprestController.text,
  //                       difference: shortExcessController.text,
  //                       cashInHand: cashinhandController.text,
  //                       detailsitems: updatesubdetails,
  //                     )
  //                   ],
  //                 );
  //                 await ProductsController().postImprest(stockTake, context);
  //
  //
  //             },
  //
  //
  //             child: const Text('Update', style: TextStyle(color: Colors.black)),
  //           ),
  //         ),
  //       ),
  //     );
  //   }
  // }

}
