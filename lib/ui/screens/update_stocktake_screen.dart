import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:multi_select_flutter/util/multi_select_list_type.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/ui/widgets/compressimage.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_text_field.dart';
import 'package:retail_audit_app/ui/widgets/reuseble_conatiner.dart';

import '../../services/shared_pref_service.dart';
import '../widgets/navigation_bar.dart';
import '../widgets/reuseable_buttons.dart';


class AddStock extends StatefulWidget {
  const AddStock({super.key});

  @override
  State<AddStock> createState() => _AddStockState();
}

class _AddStockState extends State<AddStock> {

  final CustomerController = TextEditingController();
  final AuditorController = TextEditingController();
  void dispose() {
    AuditorController.dispose();
    CustomerController.dispose();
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
  String? extra7;
  final List<String> _items = ["Apple", "Banana", "Cherry", "Mango", "Pineapple"];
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
                          Container(
                            height: 50,
                            width: size.width * 1,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: MultiSelectDialogField(
                              items: _items.map((item) => MultiSelectItem(item, item)).toList(),
                              title: Text("Select Items"),
                              searchable: true,
                              listType: MultiSelectListType.LIST,
                              initialValue: _selectedItems,
                              chipDisplay: MultiSelectChipDisplay.none(),
                              dialogHeight: 300.0, // Hides the selected values display
                              onConfirm: (values) {
                                setState(() {
                                  _selectedItems = List<String>.from(values);
                                  for (var value in _selectedItems) {
                                    if (!_selectedItemQuantities.containsKey(value)) {
                                      _selectedItemQuantities[value] = 1; // Default quantity
                                    }
                                  }

                                  // Remove quantities of unselected items
                                  _selectedItemQuantities.removeWhere(
                                          (key, value) => !_selectedItems.contains(key));
                                });
                              },
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: Colors.transparent, // Makes the border invisible
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 20),
                          SingleChildScrollView(
                            child: Table(
                              border: TableBorder.all(color: Colors.black, width: 1), // Border for the table
                              columnWidths: {
                                0: FixedColumnWidth(100.0), // Width for Product Code column
                                1: FixedColumnWidth(120.0), // Width for Product Name column
                                2: FixedColumnWidth(120.0), // Width for Quantity column
                                3: FixedColumnWidth(60.0),  // Width for Action column
                              },
                              children: [
                                // Table Header Row
                                TableRow(
                                  // decoration: BoxDecoration(color: Colors.blue), // Header color
                                  children: [
                                    TableCell(
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Align(
                                          alignment: Alignment.center, // Center the content
                                          child: Text('Product Code', style: TextStyle(fontSize: 12, color: Colors.white)),
                                        ),
                                      ),
                                    ),
                                    TableCell(
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Align(
                                          alignment: Alignment.center, // Center the content
                                          child: Text('Product Name', style: TextStyle(fontSize: 12, color: Colors.white)),
                                        ),
                                      ),
                                    ),
                                    TableCell(
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Align(
                                          alignment: Alignment.center, // Center the content
                                          child: Text('Quantity', style: TextStyle(fontSize: 12, color: Colors.white)),
                                        ),
                                      ),
                                    ),
                                    TableCell(
                                      child: Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Align(
                                          alignment: Alignment.center, // Center the content
                                          child: Text('Action', style: TextStyle(fontSize: 12, color: Colors.white)),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                // Table Data Rows (Looping through _selectedItems)
                                ..._selectedItems.map((item) {
                                  final productCode = "P-${item.hashCode}"; // Example product code
                                  final productName = item; // Assuming `item` is the name

                                  return TableRow(
                                    children: [
                                      TableCell(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Align(
                                            alignment: Alignment.center, // Center the content
                                            child: Text(productCode),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Align(
                                            alignment: Alignment.center, // Center the content
                                            child: Text(productName),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Align(
                                            alignment: Alignment.center, // Center the content
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.center, // Center the row
                                              children: [
                                                // Decrease Button
                                                IconButton(
                                                  icon: Icon(Icons.remove),
                                                  onPressed: () {
                                                    setState(() {
                                                      if (_selectedItemQuantities[item]! > 1) {
                                                        _selectedItemQuantities[item] =
                                                            _selectedItemQuantities[item]! - 1;
                                                      }
                                                    });
                                                  },
                                                  iconSize: 20, // Smaller icon size
                                                ),
                                                Text(
                                                  "${_selectedItemQuantities[item]}", // Show quantity in the middle
                                                  style: TextStyle(fontSize: 12),
                                                ),
                                                // Increase Button
                                                IconButton(
                                                  icon: Icon(Icons.add),
                                                  onPressed: () {
                                                    setState(() {
                                                      _selectedItemQuantities[item] =
                                                          _selectedItemQuantities[item]! + 1;
                                                    });
                                                  },
                                                  iconSize: 20, // Smaller icon size
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                      TableCell(
                                        child: Padding(
                                          padding: EdgeInsets.all(8.0),
                                          child: Align(
                                            alignment: Alignment.center, // Center the content
                                            child: IconButton(
                                              icon: Icon(Icons.delete, color: Colors.red),
                                              onPressed: () {
                                                _removeItem(item); // Remove item from both table and dropdown
                                              },
                                              iconSize: 20, // Same size for consistency
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                }).toList(),
                              ],
                            ),
                          ),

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

                          Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                SizedBox(
                                  height: 40,
                                  width: 120,
                                  child: ReusableButtons(
                                    onPressed: () {
                                      Navigator.push(context,
                                          MaterialPageRoute(builder: (_) {
                                            return const BootomNavigation();
                                          }));
                                      // _formKey.currentState?.reset();
                                      // Navigator.pop(context);
                                      setState(() {});
                                    },
                                    icon: const Icon(
                                      Icons.cancel_rounded,
                                      color: ConstColors.black,
                                    ),
                                    name: "Cancel",
                                    colors: ConstColors.orange,
                                  ),
                                ),
                                SizedBox(
                                  height: 40,
                                  width: 120,
                                  child: Consumer<RetailAuditController>(
                                      builder: (context, rac, c) {
                                        return rac.isLoading
                                            ? const Center(
                                          child: SizedBox(
                                              height: 30,
                                              width: 30,
                                              child: CircularProgressIndicator()),
                                        )
                                            : ReusableButtons(
                                          onPressed: () async {
                                            String? userId = AppPreferences.getString(
                                                AppPreferences.userID);
                                            setState(() {
                                            });

                                          },
                                          icon: const Icon(Icons.save,
                                              color: ConstColors.black),
                                          name: "Update",
                                          colors: ConstColors.orange,
                                        );
                                      }),
                                ),
                              ],
                            ),
                          ),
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







