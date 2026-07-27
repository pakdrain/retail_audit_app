import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/product_controller.dart';

import 'package:retail_audit_app/services/shared_pref_service.dart';
import 'package:retail_audit_app/ui/widgets/compressimage.dart';

import 'package:retail_audit_app/ui/widgets/navigation_bar.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_text_field.dart';
import 'package:retail_audit_app/ui/widgets/reuseble_conatiner.dart';
import 'package:retail_audit_app/ui/widgets/text_button.dart';

import '../../controller/Stock_controller.dart';
import '../../models/Stock_Models.dart';
import '../../models/product_models.dart';
import '../widgets/dialgues.dart';



class AddStock extends StatefulWidget {
  final int? retailId;
  const AddStock({Key? key, this.retailId}) : super(key: key);

  @override
  State<AddStock> createState() => _AddStockState();
}

class _AddStockState extends State<AddStock> with SingleTickerProviderStateMixin {

  @override
  void initState() {
    Provider.of<ProductController>(context, listen: false)
        .getAllProducts();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    super.initState();
  }
  int get totalStockInHand {
    return ItemsProduct.fold(0, (sum, item) => sum + item.total_stock!.toInt());
  }

  int get totalDamageStock {
    return ItemsProduct.fold(0, (sum, item) => sum + item.damaged_stock!.toInt());
  }

  int get totalExpireStock {
    return ItemsProduct.fold(0, (sum, item) => sum + item.expired_stock!.toInt());
  }


  void addItem() {

  }

  void removeItem(int index) {
    setState(() {
      ItemsProduct.removeAt(index);
    });
  }
  int? stock_id;
  Products? selectedProduct;
  List<Products> products = [];
  List<Items> ItemsProduct = [];
  List<Products> selectedProducts = [];
  final CustomerController = TextEditingController();
  final productNameController = TextEditingController();
  final productCodeController = TextEditingController();
  final AuditorController = TextEditingController();
  final dmgStockController = TextEditingController();
  final expStockController = TextEditingController();
  final handStockController = TextEditingController();
  void dispose() {
    AuditorController.dispose();
    CustomerController.dispose();
    productNameController.dispose();
    productCodeController.dispose();
    dmgStockController.dispose();
    expStockController.dispose();
    handStockController.dispose();

    super.dispose();
  }
  CompressImage compressImage = CompressImage();
  List<String?> base64Strings = [];
  String? extra1;
  String? extra2;
  String? extra3;
  String? extra4;
  String? extra5;
  String? extra6;
  // final List<String> _items = ["Apple", "Banana", "Cherry", "Mango", "Pineapple"];
  List<String> _selectedItems = [];
  Map<String, int> _selectedItemQuantities = {};

  // Function to remove the item from both dropdown and table


  void _removeItem(String item) {
    setState(() {
      // Remove item from selected list and quantities
      _selectedItems.remove(item);
      _selectedItemQuantities.remove(item);
    });
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) {
                return const BootomNavigation();
              }));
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
          "Retail Customer Stock Take",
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
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ResuableContainer(title: "Stock Take"),
                          const SizedBox(height: 15),
                          const SizedBox(height: 20),
                          Container(
                            width: size.width*1,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                children: [
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.9,
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                            'Total Stock In Hand:',
                                            style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: ConstColors.black,)
                                        ),
                                        Text(
                                            '$totalStockInHand',
                                            style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: ConstColors.greyColor,)
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.9,
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                            'Total Expire Stock:',
                                            style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: ConstColors.black,)
                                        ),
                                        Text(
                                            '$totalExpireStock',
                                            style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: ConstColors.greyColor,)
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(
                                    width: MediaQuery.of(context).size.width *
                                        0.9,
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                            'Total Damage Stock:',
                                            style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: ConstColors.black,)
                                        ),
                                        Text(
                                            "$totalDamageStock",
                                            style: TextStyle(fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              color: ConstColors.greyColor,)
                                        ),
                                      ],
                                    ),
                                  ),

                                ],
                              ),
                            ),
                          ),
                          // Container(
                          //   height: 50,
                          //   width: size.width * 1,
                          //   decoration: BoxDecoration(
                          //     color: Colors.white,
                          //     borderRadius: BorderRadius.circular(12),
                          //   ),
                          //   child: MultiSelectDialogField(
                          //     items: _items.map((item) => MultiSelectItem(item, item)).toList(),
                          //     title: Text("Select Items"),
                          //     searchable: true,
                          //     listType: MultiSelectListType.LIST,
                          //     initialValue: _selectedItems,
                          //     chipDisplay: MultiSelectChipDisplay.none(),
                          //     dialogHeight: 300.0, // Hides the selected values display
                          //     onConfirm: (values) {
                          //       setState(() {
                          //         _selectedItems = List<String>.from(values);
                          //         for (var value in _selectedItems) {
                          //           if (!_selectedItemQuantities.containsKey(value)) {
                          //             _selectedItemQuantities[value] = 1; // Default quantity
                          //           }
                          //         }
                          //
                          //         // Remove quantities of unselected items
                          //         _selectedItemQuantities.removeWhere(
                          //                 (key, value) => !_selectedItems.contains(key));
                          //       });
                          //     },
                          //     decoration: BoxDecoration(
                          //       border: Border.all(
                          //         color: Colors.transparent, // Makes the border invisible
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          // SizedBox(height: 20),
                          // SingleChildScrollView(
                          //   child: Table(
                          //     border: TableBorder.all(color: Colors.black, width: 1), // Border for the table
                          //     columnWidths: {
                          //       0: FixedColumnWidth(100.0), // Width for Product Code column
                          //       1: FixedColumnWidth(120.0), // Width for Product Name column
                          //       2: FixedColumnWidth(120.0), // Width for Quantity column
                          //       3: FixedColumnWidth(60.0),  // Width for Action column
                          //     },
                          //     children: [
                          //       // Table Header Row
                          //       TableRow(
                          //         // decoration: BoxDecoration(color: Colors.blue), // Header color
                          //         children: [
                          //           TableCell(
                          //             child: Padding(
                          //               padding: EdgeInsets.all(8.0),
                          //               child: Align(
                          //                 alignment: Alignment.center, // Center the content
                          //                 child: Text('Product Code', style: TextStyle(fontSize: 12, color: Colors.white)),
                          //               ),
                          //             ),
                          //           ),
                          //           TableCell(
                          //             child: Padding(
                          //               padding: EdgeInsets.all(8.0),
                          //               child: Align(
                          //                 alignment: Alignment.center, // Center the content
                          //                 child: Text('Product Name', style: TextStyle(fontSize: 12, color: Colors.white)),
                          //               ),
                          //             ),
                          //           ),
                          //           TableCell(
                          //             child: Padding(
                          //               padding: EdgeInsets.all(8.0),
                          //               child: Align(
                          //                 alignment: Alignment.center, // Center the content
                          //                 child: Text('Quantity', style: TextStyle(fontSize: 12, color: Colors.white)),
                          //               ),
                          //             ),
                          //           ),
                          //           TableCell(
                          //             child: Padding(
                          //               padding: EdgeInsets.all(8.0),
                          //               child: Align(
                          //                 alignment: Alignment.center, // Center the content
                          //                 child: Text('Action', style: TextStyle(fontSize: 12, color: Colors.white)),
                          //               ),
                          //             ),
                          //           ),
                          //         ],
                          //       ),
                          //
                          //       // Table Data Rows (Looping through _selectedItems)
                          //       ..._selectedItems.map((item) {
                          //         final productCode = "P-${item.hashCode}"; // Example product code
                          //         final productName = item; // Assuming `item` is the name
                          //
                          //         return TableRow(
                          //           children: [
                          //             TableCell(
                          //               child: Padding(
                          //                 padding: EdgeInsets.all(8.0),
                          //                 child: Align(
                          //                   alignment: Alignment.center, // Center the content
                          //                   child: Text(productCode),
                          //                 ),
                          //               ),
                          //             ),
                          //             TableCell(
                          //               child: Padding(
                          //                 padding: EdgeInsets.all(8.0),
                          //                 child: Align(
                          //                   alignment: Alignment.center, // Center the content
                          //                   child: Text(productName),
                          //                 ),
                          //               ),
                          //             ),
                          //             TableCell(
                          //
                          //               child: Padding(
                          //                 padding: EdgeInsets.all(8.0),
                          //                 child: Align(
                          //                   alignment: Alignment.center, // Center the content
                          //                   child: Row(
                          //                     mainAxisAlignment: MainAxisAlignment.center, // Center the row
                          //                     children: [
                          //                       // Decrease Button
                          //                       IconButton(
                          //                         icon: Icon(Icons.remove),
                          //                         onPressed: () {
                          //                           setState(() {
                          //                             if (_selectedItemQuantities[item]! > 1) {
                          //                               _selectedItemQuantities[item] =
                          //                                   _selectedItemQuantities[item]! - 1;
                          //                             }
                          //                           });
                          //                         },
                          //                         iconSize: 20, // Smaller icon size
                          //                       ),
                          //                       Text(
                          //                         "${_selectedItemQuantities[item]}", // Show quantity in the middle
                          //                         style: TextStyle(fontSize: 12),
                          //                       ),
                          //                       // Increase Button
                          //                       IconButton(
                          //                         icon: Icon(Icons.add),
                          //                         onPressed: () {
                          //                           setState(() {
                          //                             _selectedItemQuantities[item] =
                          //                                 _selectedItemQuantities[item]! + 1;
                          //                           });
                          //                         },
                          //                         iconSize: 20, // Smaller icon size
                          //                       ),
                          //                     ],
                          //                   ),
                          //                 ),
                          //               ),
                          //             ),
                          //             TableCell(
                          //               child: Padding(
                          //                 padding: EdgeInsets.all(8.0),
                          //                 child: Align(
                          //                   alignment: Alignment.center, // Center the content
                          //                   child: IconButton(
                          //                     icon: Icon(Icons.delete, color: Colors.red),
                          //                     onPressed: () {
                          //                       _removeItem(item); // Remove item from both table and dropdown
                          //                     },
                          //                     iconSize: 20, // Same size for consistency
                          //                   ),
                          //                 ),
                          //               ),
                          //             ),
                          //           ],
                          //         );
                          //       }).toList(),
                          //     ],
                          //   ),
                          // ),

                          const SizedBox(height: 20),

                          SizedBox(
                            // height: 55,
                            width: size.width * 1,
                            child: ReusableTextField(
                                label: 'Customer Remarks',
                                controllerField: CustomerController,
                                readonly: false,
                                maxvalue: 2,
                                radiusValue: 2.0),
                          ),

                          const SizedBox(height: 20),

                          SizedBox(
                            // height: 55,
                            width: size.width * 1,
                            child: ReusableTextField(
                                label: 'Auditor Remarks',
                                controllerField: AuditorController,
                                readonly: false,
                                maxvalue: 2,
                                radiusValue: 2.0),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Stack(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 50),
                                  child: GridView.builder(
                                      itemCount: base64Strings.length,
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      gridDelegate:
                                      const SliverGridDelegateWithFixedCrossAxisCount(
                                          childAspectRatio: 5 / 6.6,
                                          crossAxisCount: 3,
                                          crossAxisSpacing: 10,
                                          mainAxisSpacing: 10),
                                      itemBuilder: (_, index) {
                                        return Column(
                                          children: [
                                            SizedBox(
                                              height: 130,
                                              width: size.width * 0.26,
                                              child: Stack(
                                                children: [
                                                  Container(
                                                    height: 120,
                                                    width: size.width * 0.25,
                                                    decoration: BoxDecoration(
                                                        border: Border.all(
                                                            color: Colors.blue)),
                                                    child: ClipRRect(
                                                      borderRadius:
                                                      BorderRadius.circular(8),
                                                      child: Image.memory(
                                                        base64Decode(
                                                            base64Strings[index]!),
                                                        fit: BoxFit.fill,
                                                      ),
                                                    ),
                                                  ),
                                                  Align(
                                                    alignment: Alignment.topRight,
                                                    child: CircleAvatar(
                                                      backgroundColor:
                                                      ConstColors.white,
                                                      radius: 18,
                                                      child: IconButton(
                                                        onPressed: () {
                                                          base64Strings.removeAt(index);
                                                          setState(() {});
                                                        },
                                                        icon: const Icon(
                                                          Icons.delete,
                                                          color: Colors.red,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                            index == 0
                                                ? const Text('Image1')
                                                : index == 1
                                                ? const Text('Image2')
                                                : index == 2
                                                ? const Text('Image3')
                                                : index == 3
                                                ? const Text('Image4')
                                                : index == 4
                                                ? const Text('Image5')
                                                : index == 5
                                                ? const Text('Image6')
                                                : const Text('Image7'),
                                          ],
                                        );
                                      }),
                                ),
                                Positioned(
                                  left: 10,
                                  right: 10,
                                  top: 0,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Container(
                                        height: 35,
                                        padding: const EdgeInsets.only(
                                            bottom: 4, left: 10, right: 10),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: ConstColors.white, width: 3),
                                          borderRadius: BorderRadius.circular(4),
                                          color: ConstColors.yellowColor,
                                        ),
                                        child: const Center(
                                          child: Text(
                                            "Pictures",
                                            style: TextStyle(
                                                color: ConstColors.black,
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                fontFamily: 'avenirMedium.ttf'),
                                          ),
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () async {
                                          if (base64Strings.length <= 5) {
                                            File? selectedImage =
                                            await compressImage.pickImage();
                                            if (selectedImage != null) {
                                              File? compressedFile = await compressImage
                                                  .compressImage(selectedImage.path);
                                              List<int> imgIntList =
                                              await compressedFile!.readAsBytes();

                                              setState(() {
                                                base64Strings
                                                    .add(base64Encode(imgIntList));
                                              });

                                              for (var i = 0;
                                              i < base64Strings.length;
                                              i++) {
                                                // ... your existing conditions ...

                                                if (i == 0) {
                                                  extra1 = base64Strings[i];
                                                } else if (i == 1) {
                                                  extra2 = base64Strings[i];
                                                } else if (i == 2) {
                                                  extra3 = base64Strings[i];
                                                } else if (i == 3) {
                                                  extra4 = base64Strings[i];
                                                } else if (i == 4) {
                                                  extra5 = base64Strings[i];
                                                } else if (i == 5) {
                                                  extra6 = base64Strings[i];
                                                } else {
                                                  debugPrint("Unexpected index: $i");
                                                }
                                              }
                                              setState(() {});
                                            }
                                          } else {
                                            Fluttertoast.showToast(
                                                msg: "Maximum 6 image allowed!");
                                          }
                                        },
                                        child: ClipRRect(
                                            borderRadius: BorderRadius.circular(8),
                                            child: const Icon(
                                              size: 40,
                                              color: Colors.white,
                                              Icons.add_a_photo,
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Consumer<StockRepository>(
                                  builder: (context, Stockrepo, child) {
                                    return MyIconButton(
                                      padding: 12,
                                      onPressed: () async {
                                        final empNo = AppPreferences.getString(
                                            AppPreferences.userID);
                                        final stockId = await Stockrepo.AddStock(Stock(
                                            retailid: widget.retailId,
                                            createdby: empNo.toString(),
                                            totalstock: int.parse("$totalStockInHand"),
                                            expiredstock: int.parse("$totalExpireStock"),
                                            damagedstock: int.parse("$totalDamageStock"),
                                            AuditorRemarks: AuditorController.text,
                                            custRemarks: CustomerController.text,
                                            items: ItemsProduct),
                                            context: context);

                                        if (stockId != null && stockId != "") {
                                          final imagesData = {
                                            "idd": 0,
                                            "stock_mast_id": stockId, // Pass the generated stock ID here
                                            "image_1": extra1 ?? "",
                                            "image_2": extra2 ?? "",
                                            "image_3": extra3 ?? "",
                                            "image_4": extra4 ?? "",
                                            "image_5": extra5 ?? "",
                                            "image_6": extra6 ?? ""
                                          };

                                          await Stockrepo.imagePutPostData(imagesData, context, stockId);

                                        } else {
                                          Fluttertoast.showToast(msg: "Something Went Wrong." );
                                        }


                                        setState(() {});
                                      },
                                      icon: Icons.save,
                                      iconColor: ConstColors.greenColor,
                                      backGroundColor: ConstColors.white,
                                      title: 'Save',
                                      // isLoading: oRepo.isLoading,
                                    );
                                  }
                              ),
                              MyIconButton(
                                padding: 12,
                                isLoading: false,
                                onPressed: () async {
                                  showDialog(
                                    context: context,
                                    builder: (dialogContext) {
                                      return StatefulBuilder(
                                        builder: (context, dialogueState) {
                                          final productProvider = context.read<ProductController>();
                                          return openItemDialogue<Products>(
                                            context: context,
                                            productNameController: productNameController,
                                            dmgStockController: dmgStockController,
                                            handStockController: handStockController,
                                            expStockController: expStockController,
                                            suggestionsCallback: (query) async {
                                              final suggestions = await productProvider.getAllProduct(query: query);
                                              return suggestions;

                                            },

                                            itemBuilder: (context, suggestion) {
                                              return ListTile(
                                                title: Text(suggestion.itemDesc ?? ''),

                                              );

                                            },

                                            onSuggestionSelected: (suggestion) {
                                              expStockController.clear();
                                              handStockController.clear();
                                              dmgStockController.clear();

                                              FocusScope.of(context).requestFocus();
                                              selectedProduct = suggestion;
                                              productNameController.text = selectedProduct?.itemDesc ?? '';
                                              dialogueState(() {});
                                            },

                                            onSubmit: () {
                                              if (selectedProduct != null) {
                                                setState(() {
                                                  ItemsProduct.add(Items(
                                                    title: selectedProduct!.itemDesc,
                                                    item_id: int.parse(selectedProduct!.itemId.toString()),// Selected product's description
                                                    total_stock: int.tryParse(handStockController.text) ?? 0,
                                                    expired_stock: int.tryParse(expStockController.text) ?? 0,
                                                    damaged_stock: int.tryParse(dmgStockController.text) ?? 0,
                                                  ));
                                                  handStockController.clear();
                                                  expStockController.clear();
                                                  dmgStockController.clear();
                                                  selectedProduct = null;
                                                  setState(() {  });

                                                });
                                                Navigator.pop(context);
                                                Fluttertoast.showToast(msg: "Product added successfully!");
                                              } else {
                                                Fluttertoast.showToast(msg: "Please select a product!");
                                              }


                                            },
                                            onPop: () {

                                              expStockController.clear();
                                              handStockController.clear();
                                              dmgStockController.clear();
                                              Navigator.pop(context);
                                            },
                                          );
                                        },
                                      );
                                    },
                                  );
                                },
                                icon: Icons.add,
                                iconColor: Colors.blue,
                                backGroundColor: Colors.white,
                                title: "Add item",
                              ),


                              MyIconButton(
                                padding: 12,
                                isLoading: false,
                                onPressed: () {
                                  MyAlertDialogues.simpleCupertinoDialogue(
                                      context: context,
                                      title: 'Do you really want to quit?',
                                      onYes: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      });
                                },
                                icon: Icons.clear,
                                iconColor: ConstColors.redColor,
                                backGroundColor: ConstColors.white,
                                title: 'Cancel',
                              ),
                            ],
                          ),
                          SizedBox(height: 20,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.33,
                                child: Center(
                                    child: Text(
                                      "Item",
                                      style: TextStyle(
                                          fontSize: 11,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white),
                                    )),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.16,
                                child: Text(
                                  "In Hand",
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.16,
                                child: Text(
                                  "Expire",
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.16,
                                child: Text(
                                  "Damage",
                                  style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                              SizedBox(
                                width: MediaQuery.of(context).size.width * 0.10,
                                child: Text(
                                  "",
                                  style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white),
                                ),
                              ),
                            ],
                          ),

                          Divider(color: Colors.white, height: 1),

                          ListView.builder(
                            shrinkWrap: true,
                            itemCount: ItemsProduct.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (_, index) {
                              return Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width * 0.33,
                                      child: Text(
                                        '${ItemsProduct[index].title}',
                                        maxLines: 1,
                                        style: TextStyle(
                                            overflow: TextOverflow.ellipsis,
                                            color: Colors.white),
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width * 0.16,
                                      child: Text(
                                        '${ItemsProduct[index].total_stock}',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width * 0.16,
                                      child: Text(
                                        '${ItemsProduct[index].expired_stock}',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width * 0.16,
                                      child: Text(
                                        '${ItemsProduct[index].damaged_stock}',
                                        style: TextStyle(color: Colors.white),
                                      ),
                                    ),
                                    SizedBox(
                                      width: MediaQuery.of(context).size.width * 0.10,
                                      child: IconButton(
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AlertDialog(
                                                title: Text('Want to delete this item?'),
                                                actions: [
                                                  TextButton(
                                                    onPressed: () {
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text('No'),
                                                  ),
                                                  TextButton(
                                                    onPressed: () {
                                                      removeItem(index);
                                                      Navigator.pop(context);
                                                    },
                                                    child: Text('Yes'),
                                                  ),
                                                ],
                                              );
                                            },
                                          );
                                        },
                                        icon: const Icon(
                                          Icons.cancel_outlined,
                                          color: Colors.red,
                                          size: 20,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                          // DataTable(
                          //   columns: [
                          //     DataColumn(label: Text('Product',style: TextStyle(fontSize: 10),)),
                          //     DataColumn(label: Text('Stock In Hand')),
                          //     DataColumn(label: Text('Expire Stock')),
                          //     DataColumn(label: Text('Damage Stock')),
                          //     DataColumn(label: Text('Action')),
                          //   ],
                          //   rows: products
                          //       .map(
                          //         (product) => DataRow(cells: [
                          //       DataCell(Text(product.itemDesc.toString())),
                          //       DataCell(Text(product.stockInHand.toString())),
                          //       DataCell(Text(product.expireStock.toString())),
                          //       DataCell(Text(product.damageStock.toString())),
                          //       DataCell(
                          //         IconButton(
                          //           icon: Icon(Icons.delete, color: Colors.red),
                          //           onPressed: () async {
                          //             // Show confirmation dialog
                          //             bool? confirmDelete = await showDialog<bool>(
                          //               context: context,
                          //               builder: (BuildContext context) {
                          //                 return AlertDialog(
                          //                   title: Text('Confirm Delete'),
                          //                   content: Text(
                          //                       'Are you sure you want to delete this product?'),
                          //                   actions: [
                          //                     TextButton(
                          //                       onPressed: () {
                          //                         Navigator.pop(context, false);
                          //                       },
                          //                       child: Text('No'),
                          //                     ),
                          //                     TextButton(
                          //                       onPressed: () {
                          //                         Navigator.pop(context, true);
                          //                       },
                          //                       child: Text('Yes'),
                          //                     ),
                          //                   ],
                          //                 );
                          //               },
                          //             );
                          //             if (confirmDelete == true) {
                          //               deleteProduct(product);
                          //             }
                          //           },
                          //         ),
                          //       ),
                          //     ]),
                          //   )
                          //       .toList(),
                          // ),

                        ],
                      ),
                    )
                  ],
                ),
              ),

            );}),


    );
  }
}




// Future<void> saveProductsToBackend() async {
//   try {
//     // Example API URL
//     final response = await http.post(
//       Uri.parse('https://your-api-url.com/save-products'),
//       body: json.encode({
//         'products': products.map((product) => {
//           'itemDesc': product.itemDesc,
//           'stockInHand': product.stockInHand,
//           'expireStock': product.expireStock,
//           'damageStock': product.damageStock,
//         }).toList(),
//       }),
//     );
//
//     if (response.statusCode == 200) {
//       // Data saved successfully
//       print('Products saved successfully');
//     } else {
//       // Handle error
//       print('Error saving products');
//     }
//   } catch (e) {
//     print('Error: $e');
//   }
// }