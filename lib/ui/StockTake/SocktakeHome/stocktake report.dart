import 'dart:convert';
import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/ui/StockTake/CashSale/Cash%20Sale.dart';
import 'package:retail_audit_app/ui/StockTake/Report/ReportHome.dart';


import '../../../constants/constants.dart';
import '../../../controller/ProductControllers.dart';

import '../../../models/ItemsDetail_Model.dart';
import '../../../models/STOCKMODEL.dart';
import '../../../models/StocktakePostModel.dart';
import '../../widgets/compressimage.dart';

class ProductTableScreen extends StatefulWidget {
  String ?branch_id;
  String ?store_id;
  String ?item_code1;
  String ?item_code_2;
  String ? sdate;
  String ? edate;
  String ?stock_id;
  String? BranchName;

  ProductTableScreen({
    this.branch_id,
    this.store_id,
    this.item_code1,
    this.item_code_2,
    this.sdate,
    this.edate,
    this.stock_id,
    this.BranchName
  }
      );
  @override
  State<ProductTableScreen> createState() => _ProductTableScreenState();
}

class _ProductTableScreenState extends State<ProductTableScreen> {

  List<Items> inputitems = [];
  List<String?> base64Strings = [];
  String? base64String;
  CompressImage compressImage = CompressImage();
  String? frontSide;
  String? freezerInside;
  String? freezerOutside;
  String? priceList;
  String? barcode;
  String? extra1;
  String? extra2;
  String? extra3;
  String? extra4;
  String? extra5;
  String? extra6;
  String? extra7;
  List<StockControllers> stockControllersList = [];
  List<Focusnodes> focusList = [];

// Add more for other fields as needed
  int calculateStock(int itemId) {
    int totalAmount = 0;

    try {
      if (!stockControllersMap.containsKey(itemId)) return 0;
      var ctrl = stockControllersMap[itemId]!;
      double qty = double.tryParse(ctrl.weightdenomination.text) ??
          0.0; // Use actual value per item if needed
      double physicalStock = double.tryParse(
          ctrl.physicalStockController.text) ?? 0.0;
      double sale = double.tryParse(ctrl.saleController.text) ?? 0.0;
      double returnType = double.tryParse(ctrl.returnController.text) ?? 0.0;
      double expiry = double.tryParse(ctrl.expiryController.text) ?? 0.0;
      double damage = double.tryParse(ctrl.damageController.text) ?? 0.0;
      double cbal = double.tryParse(ctrl.cbal.text) ?? 0.0;

      double physicalStockTotal = qty * physicalStock;
      double saleTotal = qty * sale;
      double returnTotal = qty * returnType;
      double expiryTotal = qty * expiry;
      double damageTotal = qty * damage;

      totalAmount =
          (physicalStockTotal + saleTotal + returnTotal + expiryTotal +
              damageTotal).toInt();
      double totalQuantity = physicalStock + sale + returnType + expiry +
          damage;
      double difference = totalQuantity - cbal;

      // Update controllers
      ctrl.physicalStockTotalController.text =
          physicalStockTotal.toStringAsFixed(0);
      ctrl.saleTotalController.text = saleTotal.toStringAsFixed(0);
      ctrl.returnTotalController.text = returnTotal.toStringAsFixed(0);
      ctrl.expiryTotalController.text = expiryTotal.toStringAsFixed(0);
      ctrl.damageTotalController.text = damageTotal.toStringAsFixed(0);

      ctrl.totalQty.text = totalQuantity.toStringAsFixed(0);
      ctrl.totalSum.text = totalAmount.toStringAsFixed(0);
      ctrl.totalStock.text = totalQuantity.toStringAsFixed(0);
      ctrl.diff.text = difference.toStringAsFixed(0);

      print("Calculated total for index $itemId: $totalAmount, Diff: ${ctrl.diff
          .text}");

      return totalAmount;
    } catch (e) {
      debugPrint('Error in calculateStock for index $itemId: $e');
      return 0;
    }
  }

  // void initializeStockControllers(int length) {
  //   stockControllersList = List.generate(
  //     length,
  //         (_) =>
  //         StockControllers(), // your model with all TextEditingControllers
  //   );
  // }
  //
  // void initializeFocusNodes(int length) {
  //   focusList = List.generate(
  //     length,
  //         (_) =>
  //         Focusnodes(
  //         ),
  //   );
  // }

  int tryParseInt(String value) {
    try {
      return double.parse(value).toInt();
    } catch (_) {
      return 0;
    }
  }

  double tryParse(String value, {double fallback = 0.0}) {
    try {
      return double.parse(value);
    } catch (e) {
      print("Parsing error for value: $value - $e");
      return fallback;
    }
  }

  List<MasterDetail> products1 = [];
  StockTakePostModel ?stockTake;
  TextEditingController _searchController = TextEditingController();
  List<dynamic> filteredProducts = [];
  List<dynamic> allProducts = [];

  List<TextEditingController> cbalControllers = [];
  bool isDcAscending = false;

  @override
  void initState() {
    super.initState();
    setState(() {
      _searchController = TextEditingController();
      _searchController.addListener(_onSearchChanged); // Add this listener!


      print("this is store id${widget.store_id}");
      print("this is edate ${widget.edate}");


      if(widget.store_id!.isNotEmpty) {
        Provider.of<ProductsController>(context, listen: false)
            .getAuditorDivision(
          branch_id: widget.branch_id.toString(),
          store_id: widget.store_id.toString(),
          item_code_1: widget.item_code1.toString(),
          item_code_2: widget.item_code_2.toString(),
          sdate: widget.sdate.toString(),
          edate: widget.edate.toString(),
        )
            .then((_) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            final productsController = Provider.of<ProductsController>(
                context, listen: false);

            // Filter products initially, only showing items where closingBalance != 0
            productsController.products = productsController.products
                .where((item) => item.closingBalance != 0)
                .toList();

            // Initialize both allProducts and filteredProducts with the initial (filtered) data
            allProducts = productsController.products;
            filteredProducts =
                List.from(allProducts); // Start with all products showing
            // After initializing allProducts and filteredProducts:
            filteredProducts.sort((a, b) =>
            a.itemDesc?.toLowerCase().compareTo(
                b.itemDesc?.toLowerCase() ?? '') ?? 0);

            // Initialize controllers and focus nodes for the full filtered list
            // Ensure these are initialized *after* allProducts is set.
            // if (stockControllersList.length != allProducts.length) {
            //   initializeStockControllers(allProducts.length);
            // }
            // if (focusList.isEmpty) {
            //   initializeFocusNodes(allProducts.length);
            // }

            setState(() {}); // Trigger initial UI update after data is ready
          });
        });
      }else{
        fetchProducts();
      }
    });

  }

  void _onSearchChanged() {
    if (_searchController.text.isEmpty) {
      // If search bar is empty, show all products
      setState(() {
        filteredProducts = List.from(allProducts);
      });
    } else {
      // Filter products based on search query
      setState(() {
        filteredProducts = allProducts.where((product) {
          // Assuming your product models (MasterDetail or Product_model) have an 'itemDesc'
          // or a property you want to search by.
          final description = product.itemDesc?.toLowerCase() ?? '';
          final searchQuery = _searchController.text.toLowerCase();
          return description.contains(searchQuery);
        }).toList();
      });
    }
  }

  // void fetchProducts() async {
  //   products1 = await Provider.of<ProductsController>(context, listen: false)
  //       .getdetailsproductbyid(Stock_id: widget.stock_id);
  //
  //   if (products1 != null) {
  //     // Filter where closingBalance is not 0
  //     products1 = products1!
  //         .where((item) => item.closingBalance != 0)
  //         .toList();
  //   }
  //   products1=filteredProducts;
  //
  //   setState(() {}); // Refresh UI
  // }
  void fetchProducts() async {
    try {
      // Fetch products from API
      products1 = await Provider.of<ProductsController>(context, listen: false)
          .getdetailsproductbyid(Stock_id: widget.stock_id);

      if (products1 != null && products1!.isNotEmpty) {
        // Filter where closingBalance is not 0
        products1 = products1!
            .where((item) => item.closingBalance != 0)
            .toList();

        // Sort A to Z by itemDesc
        products1!.sort((a, b) {
          final descA = (a.itemDesc ?? '').toLowerCase();
          final descB = (b.itemDesc ?? '').toLowerCase();
          return descA.compareTo(descB);
        });

        // Initialize both allProducts and filteredProducts
        allProducts = products1!;
        filteredProducts = List.from(allProducts); // Start with all products showing

        // Initialize controllers for all products
        for (var product in allProducts) {
          final itemId = product.itemId ?? 0;
          stockControllersMap.putIfAbsent(itemId, () => StockControllers());
          focusNodesMap.putIfAbsent(itemId, () => Focusnodes());
        }
      } else {
        // Handle empty or null response
        products1 = [];
        allProducts = [];
        filteredProducts = [];
      }
    } catch (e) {
      print('Error fetching products: $e');
      // Handle error state appropriately
      products1 = [];
      allProducts = [];
      filteredProducts = [];
    } finally {
      setState(() {}); // Refresh UI
    }
  }

  void initializeStockControllersWITH0(int length) {
    stockControllersList = List.generate(
      length,
          (_) {
        final controller = StockControllers();
        controller.saleController.text = '';
        controller.cbal.text = '';
        controller.diff.text = '';
        controller.damageController.text = '';
        controller.physicalStockController.text = '';
        controller.expiryController.text = '';
        controller.totalQty.text = '';
        controller.damageTotalController.text = '';
        controller.expiryTotalController.text = '';
        controller.physicalStockTotalController.text = "";
        controller.returnTotalController.text = '';
        controller.totalSum.text = '';
        controller.totalQty.text = '';
        controller.totalStock.text = '';
        return controller;
      },
    );
  }

  // Replace your current controller lists with these:
  Map<int, StockControllers> stockControllersMap = {};
  Map<int, Focusnodes> focusNodesMap = {};

// Modify your calculation function to use the map:

  @override
  void dispose() {


    super.dispose();
  }
  double calculateTotalClosingPkt() {
    double total = 0.0;
    stockControllersMap.forEach((itemId, controller) {
      try {
        total += double.tryParse(controller.cbal.text) ?? 0.0;
      } catch (e) {
        debugPrint('Error parsing closingPkt: $e');
      }
    });
    return total;
  }

  double calculateTotalTStock() {
    double total = 0.0;
    stockControllersMap.forEach((itemId, controller) {
      try {
        total += double.tryParse(controller.totalQty.text) ?? 0.0;
      } catch (e) {
        debugPrint('Error parsing TStock: $e');
      }
    });
    return total;
  }

  double calculateTotalDifference() {
    double total = 0.0;
    stockControllersMap.forEach((itemId, controller) {
      try {
        total += double.tryParse(controller.diff.text) ?? 0.0;
      } catch (e) {
        debugPrint('Error parsing difference: $e');
      }
    });
    return total;
  }

  @override
  Widget build(BuildContext context) {

    final size = MediaQuery.of(context).size;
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
        automaticallyImplyLeading: false,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        title: const Text(
          "Stock Take Form",
          style: TextStyle(
              color: ConstColors.white,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'avenirMedium.ttf'),
        ),
      ),
      body:


      Container(
        height: double.infinity,
        width: double.infinity,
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
        child: Column(
          children: [
            SizedBox(
              height: 40,
            ),
            Container(
                height: 55,
                width: size.width * 0.9,
                decoration: BoxDecoration(
                  color: ConstColors.amber,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Center(
                    child:RichText(
                      text: TextSpan(
                        style: TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w500,
                          // fontSize: 22,
                          fontFamily: 'Assistant-VariableFont_wght.ttf',
                        ),
                        children: [
                          TextSpan(text: "Stock Take Form",style: TextStyle(fontSize: 14)),
                          TextSpan(text: " (${widget.BranchName})",style: TextStyle(fontSize: 12)),
                        ],
                      ),
                    )

                )),
            SizedBox(height:10,),
            Container(
              height: 40,
              width: 320,
              child: TextField(
                style: TextStyle(
                  color: ConstColors.white,
                  height: 1.1, // 👈 this lowers the text and the cursor a bit
                ),
                // style: TextStyle(color: ConstColors.white),
                controller: _searchController,
                onTap:  _onSearchChanged,
                cursorColor: Colors.white,
                cursorHeight: 18, // optional
                cursorRadius: CupertinoScrollbar.defaultRadius,
                decoration: const InputDecoration(
                  hintText: 'Search product...',
                  hintStyle: TextStyle(color: Colors.white),
                  prefixIcon: Icon(Icons.search, color: Colors.white),
                  isDense: true,

                  // 👇 Ye value thoda neeche laata hai text aur cursor ko
                  contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),

                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                  border: OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white),
                  ),
                ),
              ),
            ),

            SizedBox(
              height: 10,
            ),
            Container(
              color: ConstColors.amber,
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Row(
                // mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  SizedBox(
                    width: 15,
                  ),
                  Text('Product Name',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Assistant-VariableFont_wght.ttf')),
                  SizedBox(
                    width: 50,
                  ),
                  Text('UOM',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Assistant-VariableFont_wght.ttf')),
                  SizedBox(
                    width: 18,
                  ),
                  Center(
                    child: Text('C.Bal',
                        style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontFamily: 'Assistant-VariableFont_wght.ttf')),
                  ),
                  SizedBox(
                    width: 20,
                  ),
                  Text('T. Stock',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Assistant-VariableFont_wght.ttf')),
                  SizedBox(
                    width: 13,
                  ),
                  Text('Diff.',
                      style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontFamily: 'Assistant-VariableFont_wght.ttf')),
                ],
              ),
            ),

            Expanded(
              flex: 12,
              child:


              Consumer<ProductsController>(
                builder: (context, productController, child) {
                  // productController.isLoading will indicate if the initial data fetch is still ongoing.
                  // The `productsToShow` variable is no longer needed in this exact form,
                  // as `allProducts` (and thus `filteredProducts`) is initialized from it.
                  final isLoading = productController.isLoading;

                  // Use filteredProducts directly as the source for your ListView.
                  // This list will be updated by _onSearchChanged.
                  final currentList = filteredProducts;

                  if (isLoading || currentList.isEmpty) {
                    return Center(
                      child: isLoading
                          ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(),
                      )
                          : currentList.isEmpty && !isLoading // Show message only if no results AND not loading
                          ? const Text("No products found.")
                          : const SizedBox.shrink(), // Or an empty container if you don't want any message
                    );
                  }


                  return ListView.builder(
                    itemCount: currentList.length+1,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      if (index < currentList.length) {
                        final product = currentList[index];
                        final itemId = product.itemId ?? 0;
                        stockControllersMap.putIfAbsent(itemId, () => StockControllers());
                        focusNodesMap.putIfAbsent(itemId, () => Focusnodes());
                        final controllers = stockControllersMap[itemId]!;
                        final focusNodes = focusNodesMap[itemId]!;

                        // Common properties for both product types
                        final description = product.itemDesc ?? '';
                        final displayText = description.length > 50
                            ? description.substring(0, 50) + '...'
                            : description;

                        // Initialize controllers with product data
                        // controllers.cbal.text = product.closingBalance.toString();
                        // controllers.weightdenomination.text = product.weigtinkgs.toString();
                        // Get the values to display
                        String cbal = controllers.cbal.text.isNotEmpty ? controllers.cbal.text : '0';
                        String tStock = controllers.totalQty.text.isNotEmpty ? controllers.totalQty.text : '0';
                        String differ = controllers.diff.text.isNotEmpty ? controllers.diff.text : '0';
                        // Handle total stock and difference based on product type
                        // String tStock;
                        // String differ;
//update
                        if (product is MasterDetail) {
                          if (controllers.cbal.text.isEmpty) {
                            cbal = product.closingBalance?.toString() ?? '0';
                            controllers.cbal.text = cbal;
                          }
                          if (controllers.totalQty.text.isEmpty) {
                            tStock = (product.totalStock ?? 0).toString();
                            controllers.totalQty.text = tStock;
                          }
                          if (controllers.diff.text.isEmpty) {
                            differ = (product.differenceStock ?? 0).toString();
                            controllers.diff.text = differ;
                          }
                          if (controllers.weightdenomination.text.isEmpty) {

                            controllers.weightdenomination.text = product.weigtinkgs.toString()??"0";
                          }


                          return Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return StatefulBuilder(
                                          builder: (context, setState) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius
                                                      .circular(8)),
                                              title: Row(
                                                children: [
                                                  Center(child: Text(
                                                    '${product.itemDesc}',
                                                    style: TextStyle(fontSize: 12,
                                                        fontWeight: FontWeight
                                                            .w500,
                                                        color: ConstColors
                                                            .black),)),
                                                  Text(product.closingBalance.toString())
                                                ],
                                              ),
                                              semanticLabel: '${product
                                                  .itemDesc}',
                                              insetPadding: EdgeInsets
                                                  .symmetric(horizontal: 16,
                                                  vertical: 24),
                                              // Adds safe padding
                                              contentPadding: const EdgeInsets
                                                  .all(16),
                                              content: SingleChildScrollView(
                                                child: Column(
                                                  mainAxisSize: MainAxisSize
                                                      .min,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Expanded(flex: 5,
                                                            child: SizedBox()),
                                                        Expanded(flex: 2,
                                                            child: Center(
                                                                child: Text(
                                                                    'Qty',
                                                                    style: TextStyle(
                                                                        fontSize: 16,
                                                                        fontWeight: FontWeight
                                                                            .w600)))),
                                                        Expanded(flex: 3,
                                                            child: Center(
                                                                child: Text(
                                                                    'KG',
                                                                    style: TextStyle(
                                                                        fontSize: 16,
                                                                        fontWeight: FontWeight
                                                                            .w600)))),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(flex: 5,
                                                              child: Text("Physical Stock:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              keyboardType: TextInputType.number,
                                                              controller: controllers
                                                                  .physicalStockController,
                                                              focusNode: focusNodes
                                                                  .physicalStockFocus,
                                                              textAlign: TextAlign.center,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.saleFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(index);

                                                                  controllers
                                                                      .physicalStockTotalController
                                                                      .text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers
                                                                    .physicalStockTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(flex: 5, child: Text("Sale:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              keyboardType: TextInputType.number,
                                                              focusNode: focusNodes.saleFocus,
                                                              controller: controllers
                                                                  .saleController,
                                                              textAlign: TextAlign.center,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.returnFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers.saleTotalController
                                                                      .text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.weightdenomination.text=product.weigtinkgs.toString();
                                                                  // controllers.cbal.text=product.closingBalance.toString();
                                                                  // controllers.cbal.text=calculateStock(int.parse(product.closingBalance.toString())).toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.saleTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 5, child: Text("return:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              keyboardType: TextInputType.number,
                                                              controller: controllers
                                                                  .returnController,
                                                              focusNode: focusNodes.returnFocus,
                                                              textAlign: TextAlign.center,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.ExpiryFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers
                                                                      .returnTotalController
                                                                      .text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.returnTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 5, child: Text("Expiry:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              keyboardType: TextInputType.number,
                                                              focusNode: focusNodes.ExpiryFocus,
                                                              controller: controllers
                                                                  .expiryController,
                                                              textAlign: TextAlign.center,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.damageFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers
                                                                      .expiryTotalController
                                                                      .text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.cbal.text=product.closingBalance.toString();
                                                                  controllers.cbal.text=calculateStock(int.parse(product.closingBalance.toString())).toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.expiryTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 5, child: Text("Damage:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              keyboardType: TextInputType.number,
                                                              controller: controllers
                                                                  .damageController,
                                                              focusNode: focusNodes.damageFocus,
                                                              textAlign: TextAlign.center,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers
                                                                      .damageTotalController
                                                                      .text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.damageTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(height: 30),
                                                    Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color: ConstColors
                                                            .amber,
                                                        borderRadius: BorderRadius
                                                            .circular(12),
                                                      ),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 8.0,
                                                          horizontal: 8),
                                                      child: Row(
                                                        children: [
                                                          Expanded(flex: 5,
                                                              child: Text(
                                                                  'Total',
                                                                  style: TextStyle(
                                                                      fontWeight: FontWeight
                                                                          .bold))),
                                                          Expanded(flex: 2,
                                                              child: Center(
                                                                  child: Text(
                                                                      '(${controllers.totalQty
                                                                          .text})',
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight
                                                                              .bold)))),
                                                          Expanded(flex: 3,
                                                              child: Center(
                                                                  child: Text(
                                                                      '${controllers.totalSum
                                                                          .text}',
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight
                                                                              .bold)))),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(height: 16),
                                                    SizedBox(
                                                      height: 45,
                                                      width: double.infinity,
                                                      child: ElevatedButton(
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor: ConstColors
                                                              .amber,
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius
                                                                  .circular(
                                                                  10)),
                                                        ),
                                                        onPressed: () async {
                                                          inputitems.add(
                                                            Items(
                                                                oPERATION: "U",
                                                                iTEMID: product.itemId,
                                                                sTOCKDETAILID: product
                                                                    .stockDetailId ?? 0,
                                                                pHYSICALQTY: int.tryParse(
                                                                    controllers
                                                                        .physicalStockController
                                                                        .text) ?? 0,
                                                                Imprest: controllers.totalQty.text,
                                                                Difference: controllers.diff.text,
                                                                Cash_balance: controllers.totalStock.text,
                                                                sALE: int.tryParse(
                                                                    controllers.saleController
                                                                        .text) ?? 0,
                                                                rETURNQTY: int.tryParse(
                                                                    controllers.returnController
                                                                        .text) ?? 0,
                                                                eXPIREQTY: int.tryParse(
                                                                    controllers.expiryController
                                                                        .text) ?? 0,
                                                                dAMAGEQTY: int.tryParse(
                                                                    controllers.damageController
                                                                        .text) ?? 0,
                                                                tOTAL: int.tryParse(
                                                                    controllers.totalQty.text) ??
                                                                    0,
                                                                iTEMDESC: product.itemDesc,
                                                                uOM: product.uom,
                                                                cLOSINGBALANCE: int.tryParse(
                                                                    product.closingBalance
                                                                        .toString()),
                                                                Stock_id: int.parse(
                                                                    widget.stock_id.toString()),
                                                                // dIFFERENCESTOCK: int.tryParse(diff.text.toString()),
                                                                dIFFERENCESTOCK: int.tryParse(
                                                                    controllers.diff.text) ?? 0,
                                                                tOTALSTOCK: int.tryParse(
                                                                    controllers.totalSum.text) ??
                                                                    0,
                                                                weightinKgs: product.weigtinkgs
                                                            ),
                                                          );

                                                          Navigator.pop(context);
                                                        },
                                                        child: const Text(
                                                            'Submit',
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black)),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),

                                            );
                                          }
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 10),
                                        child: Text(
                                          displayText,
                                          softWrap: true,
                                          textAlign: TextAlign.start,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          product.uom ?? '',
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          product.closingBalance?.toString() ?? '',
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          tStock,
                                          maxLines: 1,
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          differ,
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                  ],
                                ),
                              ),
                              Divider(thickness: 1, color: Colors.grey,)
                            ],
                          );
                        }
                        //insert
                        if (product is Product_model) {
                          // Ensure that `index` is valid for `stockControllersList`
                          // if its length varies with `currentList`.
                          final itemId = product.itemId ??
                              0; // Assuming your product has an itemId
                          stockControllersMap.putIfAbsent(itemId, () => StockControllers());
                          focusNodesMap.putIfAbsent(itemId, () => Focusnodes());
                          final controllers = stockControllersMap[itemId]!;
                          final focusNodes = focusNodesMap[itemId]!;
                          final description = product.itemDesc ?? '';
                          final displayText = description.length > 50
                              ? description.substring(0, 50) + '...'
                              : description;
                          tStock = tStock.isNotEmpty
                              ? controllers.totalQty.text
                              : product.tStock.toString()??"0";
                          differ = differ.isNotEmpty
                              ? controllers.diff.text
                              : product.differ.toString()??"0";
                          // You need to update controllers based on the 'product' object, not based on
                          // assumed previous values or the full `productsController.products` list.
                          controllers.cbal.text = product.closingBalance.toString()??"0";
                          controllers.weightdenomination.text = product.weigtinkgs.toString()??"0";
                          // controllers.totalQty.text = product.tStock.toString();

                          print("Weight Denomination${controllers.weightdenomination.text}");

                          // final TStock = product.tStock != null && product.tStock
                          //     .toString()
                          //     .isNotEmpty
                          //     ? product.tStock.toString()
                          //     : controllers.totalQty
                          //     .text; // Consider if you want initial value from product or controller
                          // final differ = product.differ != null &&
                          //     product.differ
                          //         .toString()
                          //         .isNotEmpty
                          //     ? product.differ.toString()
                          //     : controllers.diff.text; // Same here
                          //

                          return Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      print("cbalance is :::${controllers.cbal.text}");
                                      return StatefulBuilder(
                                          builder: (context, setState) {
                                            return AlertDialog(
                                              shape: RoundedRectangleBorder(
                                                  borderRadius: BorderRadius
                                                      .circular(8)),
                                              title: Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                children: [
                                                  Text(
                                                    '${product.itemDesc}',
                                                    style: TextStyle(fontSize: 12,
                                                        fontWeight: FontWeight
                                                            .w500,
                                                        color: ConstColors
                                                            .black),),
                                                  Text(
                                                    product.closingBalance.toString(),
                                                    style: TextStyle(fontSize: 12,
                                                        fontWeight: FontWeight
                                                            .w500,
                                                        color: ConstColors
                                                            .black),)
                                                ],
                                              ),
                                              semanticLabel: '${product
                                                  .itemDesc}',
                                              insetPadding: EdgeInsets
                                                  .symmetric(horizontal: 16,
                                                  vertical: 24),
                                              // Adds safe padding
                                              contentPadding: const EdgeInsets
                                                  .all(16),
                                              content: SingleChildScrollView(
                                                child: Column(
                                                  mainAxisSize: MainAxisSize
                                                      .min,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        Expanded(flex: 5,
                                                            child: SizedBox()),
                                                        Expanded(flex: 2,
                                                            child: Center(
                                                                child: Text(
                                                                    'Qty',
                                                                    style: TextStyle(
                                                                        fontSize: 16,
                                                                        fontWeight: FontWeight
                                                                            .w600)))),
                                                        Expanded(flex: 3,
                                                            child: Center(
                                                                child: Text(
                                                                    'KG',
                                                                    style: TextStyle(
                                                                        fontSize: 16,
                                                                        fontWeight: FontWeight
                                                                            .w600)))),
                                                      ],
                                                    ),
                                                    SizedBox(height: 10),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(flex: 5,
                                                              child: Text("Physical Stock:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              controller: controllers
                                                                  .physicalStockController,
                                                              focusNode: focusNodes
                                                                  .physicalStockFocus,
                                                              textAlign: TextAlign.center,
                                                              keyboardType: TextInputType.number,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              // decoration: const InputDecoration(
                                                              //   border: InputBorder.none,
                                                              //   enabledBorder: InputBorder.none,
                                                              //   focusedBorder: InputBorder.none,
                                                              // ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.saleFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(index);

                                                                  controllers
                                                                      .physicalStockTotalController
                                                                      .text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers
                                                                    .physicalStockTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(flex: 5, child: Text("Sale:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              controller: controllers
                                                                  .saleController,
                                                              focusNode: focusNodes.saleFocus,
                                                              textAlign: TextAlign.center,
                                                              keyboardType: TextInputType.number,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.returnFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers.saleTotalController
                                                                      .text =
                                                                      calculateStock(index)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.saleTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 5, child: Text("Return:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              controller: controllers
                                                                  .returnController,
                                                              focusNode: focusNodes.returnFocus,
                                                              textAlign: TextAlign.center,
                                                              keyboardType: TextInputType.number,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onSubmitted: (_) {
                                                                FocusScope.of(context)
                                                                    .requestFocus(
                                                                    focusNodes.ExpiryFocus);
                                                              },
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers
                                                                      .returnTotalController
                                                                      .text =
                                                                      calculateStock(index)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.returnTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 5, child: Text("Expiry:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              controller: controllers
                                                                  .expiryController,
                                                              focusNode: focusNodes.ExpiryFocus,
                                                              textAlign: TextAlign.center,
                                                              keyboardType: TextInputType.number,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers
                                                                      .expiryTotalController
                                                                      .text =
                                                                      calculateStock(index)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.expiryTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    Padding(
                                                      padding: const EdgeInsets.symmetric(
                                                          vertical: 6.0),
                                                      child: Row(
                                                        children: [
                                                          Expanded(
                                                              flex: 5, child: Text("Damage:")),
                                                          Expanded(
                                                            flex: 2,
                                                            child: TextField(
                                                              keyboardType: TextInputType.number,
                                                              controller: controllers
                                                                  .damageController,
                                                              focusNode: focusNodes.damageFocus,
                                                              textAlign: TextAlign.center,
                                                              decoration: const InputDecoration(
                                                                contentPadding:
                                                                EdgeInsets.symmetric(
                                                                    vertical: 4.0),
                                                                border: OutlineInputBorder(),
                                                                isDense: true,
                                                              ),
                                                              onChanged: (_) {
                                                                setState(() {
                                                                  calculateStock(itemId);

                                                                  controllers
                                                                      .damageTotalController
                                                                      .text =
                                                                      calculateStock(index)
                                                                          .toString();
                                                                  controllers.totalQty.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                  controllers.totalSum.text =
                                                                      calculateStock(itemId)
                                                                          .toString();
                                                                }); // Trigger updates
                                                              },
                                                            ),
                                                          ),
                                                          Expanded(
                                                            flex: 3,
                                                            child: Center(
                                                              child: Text(
                                                                controllers.damageTotalController
                                                                    .text,
                                                                overflow: TextOverflow.ellipsis,
                                                                maxLines: 2,
                                                                textAlign: TextAlign.start,
                                                              ),
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(height: 30),
                                                    Container(
                                                      width: double.infinity,
                                                      decoration: BoxDecoration(
                                                        color: ConstColors
                                                            .amber,
                                                        borderRadius: BorderRadius
                                                            .circular(12),
                                                      ),
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical: 8.0,
                                                          horizontal: 8),
                                                      child: Row(
                                                        children: [
                                                          Expanded(flex: 5,
                                                              child: Text(
                                                                  'Total',
                                                                  style: TextStyle(
                                                                      fontWeight: FontWeight
                                                                          .bold))),
                                                          Expanded(flex: 2,
                                                              child: Center(
                                                                  child: Text(
                                                                      '(${controllers.totalQty
                                                                          .text})',
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight
                                                                              .bold)))),
                                                          Expanded(flex: 3,
                                                              child: Center(
                                                                  child: Text(
                                                                      '${controllers.totalSum
                                                                          .text}',
                                                                      style: TextStyle(
                                                                          fontWeight: FontWeight
                                                                              .bold)))),
                                                        ],
                                                      ),
                                                    ),
                                                    SizedBox(height: 16),
                                                    SizedBox(
                                                      height: 45,
                                                      width: double.infinity,
                                                      child: ElevatedButton(
                                                        style: ElevatedButton
                                                            .styleFrom(
                                                          backgroundColor: ConstColors
                                                              .amber,
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius: BorderRadius
                                                                  .circular(
                                                                  10)),
                                                        ),
                                                        onPressed: () async {
                                                          List<Items> itemsList = [];
                                                          print(
                                                              "store id before diving to api ${widget
                                                                  .store_id}");

                                                          inputitems.add(
                                                              Items(


                                                                  oPERATION: "I",
                                                                  iTEMID: product.itemId,
                                                                  // sTOCKDETAILID:  Items().sTOCKDETAILID ?? 0,
                                                                  pHYSICALQTY: int.tryParse(
                                                                      controllers
                                                                          .physicalStockController
                                                                          .text) ?? 0,
                                                                  sALE: int.tryParse(
                                                                      controllers
                                                                          .saleController.text) ??
                                                                      0,
                                                                  rETURNQTY: int.tryParse(
                                                                      controllers
                                                                          .returnController
                                                                          .text),
                                                                  eXPIREQTY: int.tryParse(
                                                                      controllers
                                                                          .expiryController
                                                                          .text),
                                                                  dAMAGEQTY: int.tryParse(
                                                                      controllers
                                                                          .damageController
                                                                          .text),
                                                                  tOTAL: int.tryParse(
                                                                      controllers
                                                                          .totalSum.text),
                                                                  iTEMDESC: product.itemDesc
                                                                      .toString(),
                                                                  uOM: product.uom.toString(),
                                                                  cLOSINGBALANCE: int.tryParse(
                                                                      product.closingBalance
                                                                          .toString()),
                                                                  dIFFERENCESTOCK: int.tryParse(
                                                                      controllers
                                                                          .diff.text) ?? 0,
                                                                  tOTALSTOCK: int.tryParse(
                                                                      controllers
                                                                          .totalQty.text),
                                                                  weightinKgs: product.weigtinkgs
                                                              ));
                                                          // }
                                                          Navigator.pop(
                                                              context, ProductTableScreen());
                                                        },
                                                        child: const Text(
                                                            'Submit',
                                                            style: TextStyle(
                                                                color: Colors
                                                                    .black)),
                                                      ),
                                                    ),

                                                  ],
                                                ),
                                              ),
                                            );
                                          }
                                      );
                                    },
                                  );
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    Expanded(
                                      flex: 3,
                                      child: Padding(
                                        padding: const EdgeInsets.only(left: 10),
                                        child: Text(
                                          displayText,
                                          softWrap: true,
                                          textAlign: TextAlign.start,
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          product.uom ?? '',
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          product.closingBalance.toString() ?? '',
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          tStock,
                                          maxLines: 1,
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                    Expanded(
                                      flex: 1,
                                      child: Center(
                                        child: Text(
                                          differ,
                                          style: const TextStyle(
                                              fontSize: 9, color: ConstColors.white),
                                        ),
                                      ),
                                    ),
                                    verticalDivider(),
                                  ],
                                ),
                              ),
                              Divider(thickness: 1, color: Colors.grey,),

                            ],
                          );
                        }
                      }else{
                        return Container(
                          //padding: EdgeInsets.all(12),
                          color: ConstColors.yellowColor,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              Text(
                                'Total:',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(width: 130,),
                              Text(
                                calculateTotalClosingPkt().toStringAsFixed(0),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: calculateTotalClosingPkt() < 0
                                      ? Colors.red
                                      : Colors.black,
                                ),
                              ),
                              // SizedBox(width: 10,),
                              Text(
                                calculateTotalTStock().toStringAsFixed(2),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: calculateTotalTStock() < 0
                                      ? Colors.red
                                      : Colors.black,
                                ),
                              ),
                              // SizedBox(width: 10,),
                              Text(
                                calculateTotalDifference().toStringAsFixed(2),
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: calculateTotalDifference() < 0
                                      ? Colors.red
                                      : Colors.black,
                                ),
                              ),
                            ],
                          ),

                        );
                      }
                    },
                  );
                },
              ),
            ),
            // const SizedBox(height: 20),
            // Padding(
            //   padding: const EdgeInsets.all(15.0),
            //   child: Stack(
            //     children: [
            //       Padding(
            //         padding: const EdgeInsets.only(top: 50),
            //         child: GridView.builder(
            //             itemCount: base64Strings.length,
            //             physics: const NeverScrollableScrollPhysics(),
            //             shrinkWrap: true,
            //             gridDelegate:
            //             const SliverGridDelegateWithFixedCrossAxisCount(
            //                 childAspectRatio: 5 / 6.6,
            //                 crossAxisCount: 3,
            //                 crossAxisSpacing: 10,
            //                 mainAxisSpacing: 10),
            //             itemBuilder: (_, index) {
            //               return Column(
            //                 children: [
            //                   SizedBox(
            //                     height: 130,
            //                     width: size.width * 0.26,
            //                     child: Stack(
            //                       children: [
            //                         Container(
            //                           height: 120,
            //                           width: size.width * 0.25,
            //                           decoration: BoxDecoration(
            //                               border: Border.all(
            //                                   color: Colors.blue)),
            //                           child: ClipRRect(
            //                             borderRadius:
            //                             BorderRadius.circular(8),
            //                             child: Image.memory(
            //                               base64Decode(
            //                                   base64Strings[index]!),
            //                               fit: BoxFit.fill,
            //                             ),
            //                           ),
            //                         ),
            //                         Align(
            //                           alignment: Alignment.topRight,
            //                           child: CircleAvatar(
            //                             backgroundColor:
            //                             ConstColors.white,
            //                             radius: 18,
            //                             child: IconButton(
            //                               onPressed: () {
            //                                 base64Strings.removeAt(index);
            //                                 setState(() {});
            //                               },
            //                               icon: const Icon(
            //                                 Icons.delete,
            //                                 color: Colors.red,
            //                               ),
            //                             ),
            //                           ),
            //                         )
            //                       ],
            //                     ),
            //                   ),
            //                   index == 0
            //                       ? const Text('Image1')
            //                       : index == 1
            //                       ? const Text('Image2')
            //                       : index == 2
            //                       ? const Text('Image3')
            //                       : index == 3
            //                       ? const Text('Image4')
            //                       : index == 4
            //                       ? const Text('Image5')
            //                       : index == 5
            //                       ? const Text(
            //                       'Image6')
            //                       : index == 6
            //                       ? const Text(
            //                       'Image7')
            //                       : index == 7
            //                       ? const Text(
            //                       'Image8')
            //                       : index == 8
            //                       ? const Text(
            //                       'Image9')
            //                       : index ==
            //                       9
            //                       ? const Text('Image10')
            //                       : index == 10
            //                       ? const Text('Image11')
            //                       : const Text('Image12'),
            //                 ],
            //               );
            //             }),
            //       ),
            //       Positioned(
            //         left: 10,
            //         right: 10,
            //         top: 0,
            //         child: Row(
            //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
            //           children: [
            //             Container(
            //               height: 35,
            //               padding: const EdgeInsets.only(
            //                   bottom: 4, left: 10, right: 10),
            //               decoration: BoxDecoration(
            //                 border: Border.all(
            //                     color: ConstColors.white, width: 3),
            //                 borderRadius: BorderRadius.circular(4),
            //                 color: ConstColors.yellowColor,
            //               ),
            //               child: const Center(
            //                 child: Text(
            //                   "Pictures",
            //                   style: TextStyle(
            //                       color: ConstColors.black,
            //                       fontSize: 16,
            //                       fontWeight: FontWeight.w600,
            //                       fontFamily: 'avenirMedium.ttf'),
            //                 ),
            //               ),
            //             ),
            //             GestureDetector(
            //               onTap: () async {
            //                 if (base64Strings.length <= 11) {
            //                   File? selectedImage =
            //                   await compressImage.pickImage();
            //                   if (selectedImage != null) {
            //                     File? compressedFile = await compressImage
            //                         .compressImage(selectedImage.path);
            //                     List<int> imgIntList =
            //                     await compressedFile!.readAsBytes();
            //
            //                     setState(() {
            //                       base64Strings
            //                           .add(base64Encode(imgIntList));
            //                     });
            //
            //                     for (var i = 0;
            //                     i < base64Strings.length;
            //                     i++) {
            //                       // ... your existing conditions ...
            //
            //                       if (i == 0) {
            //                         frontSide = base64Strings[i];
            //                       } else if (i == 1) {
            //                         freezerInside = base64Strings[i];
            //                       } else if (i == 2) {
            //                         freezerOutside = base64Strings[i];
            //                       } else if (i == 3) {
            //                         priceList = base64Strings[i];
            //                       } else if (i == 4) {
            //                         barcode = base64Strings[i];
            //                       } else if (i == 5) {
            //                         extra1 = base64Strings[i];
            //                       } else if (i == 6) {
            //                         extra2 = base64Strings[i];
            //                       } else if (i == 7) {
            //                         extra3 = base64Strings[i];
            //                       } else if (i == 8) {
            //                         extra4 = base64Strings[i];
            //                       } else if (i == 9) {
            //                         extra5 = base64Strings[i];
            //                       } else if (i == 10) {
            //                         extra6 = base64Strings[i];
            //                       } else if (i == 11) {
            //                         extra7 = base64Strings[i];
            //                       } else {
            //                         debugPrint("Unexpected index: $i");
            //                       }
            //                     }
            //                     setState(() {});
            //                   }
            //                 } else {
            //                   Fluttertoast.showToast(
            //                       msg: "Maximum 12 image allowed!");
            //                 }
            //               },
            //               child: ClipRRect(
            //                   borderRadius: BorderRadius.circular(8),
            //                   child: const Icon(
            //                     size: 40,
            //                     color: Colors.white,
            //                     Icons.add_a_photo,
            //                   )),
            //             ),
            //           ],
            //         ),
            //       ),
            //     ],
            //   ),
            // ),


            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [

                widget.branch_id != null &&
                    widget.branch_id.toString().trim().isNotEmpty &&
                    widget.branch_id.toString() != 'null'
                    ? ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColors.amber,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                  ),
                  onPressed: () async {
                    final productsController = Provider.of<ProductsController>(context, listen: false);
                    List<Items> itemsList = [];
                    Set<int?> processedItemIds = {};

                    // Step 1: Add items from inputitems
                    for (var entry in inputitems) {
                      try {
                        itemsList.add(
                          Items(
                              oPERATION: "I",
                              iTEMID: entry.iTEMID,
                              sALE: entry.sALE ?? 0,
                              rETURNQTY: entry.rETURNQTY ?? 0,
                              pHYSICALQTY: entry.pHYSICALQTY ?? 0,
                              dAMAGEQTY: entry.dAMAGEQTY ?? 0,
                              dIFFERENCESTOCK: entry.dIFFERENCESTOCK ?? 0,
                              cLOSINGBALANCE: entry.cLOSINGBALANCE ?? 0,
                              iTEMDESC: entry.iTEMDESC ?? "",
                              tOTAL: entry.tOTAL ?? 0,
                              uOM: entry.uOM ?? "",
                              tOTALSTOCK: entry.tOTALSTOCK ?? 0,
                              eXPIREQTY: entry.eXPIREQTY ?? 0,
                              weightinKgs: entry.weightinKgs
                          ),
                        );
                        processedItemIds.add(entry.iTEMID);
                      } catch (e) {
                        print("Error processing input item: $e");
                      }
                    }

                    print("Processed input item IDs: $processedItemIds");

                    // Step 2: Optionally add remaining products from controller
                    try {
                      for (var product in productsController.products) {
                        if (product.itemId != null && !processedItemIds.contains(product.itemId))
                        {
                          print("Adding additional itemId from products: ${product.itemId}");

                          itemsList.add(
                            Items(
                                oPERATION: "I",
                                iTEMID: product.itemId,
                                sALE: 0,
                                rETURNQTY: 0,
                                pHYSICALQTY:  0,
                                dAMAGEQTY:  0,
                                dIFFERENCESTOCK:  0,
                                cLOSINGBALANCE:  product.closingBalance,
                                iTEMDESC:  product.itemDesc,
                                tOTAL:  0,
                                uOM: product.uom ?? "",
                                tOTALSTOCK:  0,
                                eXPIREQTY:  0,
                                weightinKgs: product.weigtinkgs


                            ),
                          );
                          processedItemIds.add(product.itemId);
                        }
                      }

                    } catch (e) {
                      print("Error during productsController loop: $e");
                    }

                    // Final debug log of the full item list
                    print("Final itemsList to send: ${jsonEncode(itemsList.map((e) => e.toJson()).toList())}");

                    // Step 3: Create StockTakePostModel and call API
                    stockTake = StockTakePostModel(
                      masterOperation: 2,
                      branchId: widget.branch_id.toString(),
                      sTOREID: widget.store_id,
                      cREATEDBY: "1",
                      uPDATEDBY: "1",
                      items: itemsList,
                    );

                    int? stockId = await ProductsController().postStockTake(stockTake!, context);
                    if(stockId!=null){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ReportHomeScreen(),));
                    }
                  },

                  child: const Text('Submit', style: TextStyle(color: Colors.black)),
                )
                    : ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColors.amber,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                  ),
                  onPressed: () async {
                    // 🛠️ Your update logic goes here

                    List<Items> itemsList = [];

                    for (var entry in inputitems) {
                      itemsList.add(
                        Items(
                            oPERATION: "U", // 🟢 Use 'U' for update
                            iTEMID: entry.iTEMID,
                            sTOCKDETAILID: entry.sTOCKDETAILID,
                            sALE: entry.sALE ?? 0,
                            rETURNQTY: entry.rETURNQTY ?? 0,
                            pHYSICALQTY: entry.pHYSICALQTY ?? 0,
                            dAMAGEQTY: entry.dAMAGEQTY ?? 0,
                            dIFFERENCESTOCK: entry.dIFFERENCESTOCK ?? 0,
                            cLOSINGBALANCE: entry.cLOSINGBALANCE ?? 0,
                            iTEMDESC: entry.iTEMDESC,
                            tOTAL: entry.tOTAL ?? 0,
                            Stock_id: int.parse(widget.stock_id.toString()),
                            weightinKgs: entry.weightinKgs
                        ),
                      );
                    }

                    stockTake = StockTakePostModel(
                      masterOperation: 2,
                      branchId: widget.branch_id.toString(),
                      sTOREID: widget.store_id,
                      cREATEDBY: "1",
                      uPDATEDBY: "1",
                      items: itemsList,
                    );
                    int? stockId = await ProductsController().postStockTake(stockTake!, context);
                    if(stockId!=null){
                      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => ReportHomeScreen(),));
                    }
                  },
                  child: const Text('Update', style: TextStyle(color: Colors.black)),
                ),


                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ConstColors.amber,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
                  ),
                  onPressed: ()async{

                    final productsController = Provider.of<ProductsController>(context, listen: false);
                    List<Items> itemsList = [];
                    Set<int?> processedItemIds = {};

                    // Step 1: Add items from inputitems
                    for (var entry in inputitems) {
                      try {
                        itemsList.add(
                          Items(
                              oPERATION: "I",
                              iTEMID: entry.iTEMID,
                              sALE: entry.sALE ?? 0,
                              rETURNQTY: entry.rETURNQTY ?? 0,
                              pHYSICALQTY: entry.pHYSICALQTY ?? 0,
                              dAMAGEQTY: entry.dAMAGEQTY ?? 0,
                              dIFFERENCESTOCK: entry.dIFFERENCESTOCK ?? 0,
                              cLOSINGBALANCE: entry.cLOSINGBALANCE ?? 0,
                              iTEMDESC: entry.iTEMDESC ?? "",
                              tOTAL: entry.tOTAL ?? 0,
                              uOM: entry.uOM ?? "",
                              tOTALSTOCK: entry.tOTALSTOCK ?? 0,
                              eXPIREQTY: entry.eXPIREQTY ?? 0,
                              weightinKgs: entry.weightinKgs
                          ),
                        );
                        processedItemIds.add(entry.iTEMID);
                      } catch (e) {
                        print("Error processing input item: $e");
                      }
                    }

                    print("Processed input item IDs: $processedItemIds");

                    // Step 2: Optionally add remaining products from controller
                    try {
                      for (var product in productsController.products) {
                        if (product.itemId != null && !processedItemIds.contains(product.itemId))
                        {
                          print("Adding additional itemId from products: ${product.itemId}");

                          itemsList.add(
                            Items(
                              oPERATION: "I",
                              iTEMID: product.itemId,
                              sALE: 0,
                              rETURNQTY: 0,
                              pHYSICALQTY:  0,
                              dAMAGEQTY:  0,
                              dIFFERENCESTOCK:  0,
                              cLOSINGBALANCE:  product.closingBalance,
                              iTEMDESC:  product.itemDesc,
                              tOTAL:  0,
                              uOM: product.uom ?? "",
                              tOTALSTOCK:  0,
                              eXPIREQTY:  0,
                              weightinKgs: product.weigtinkgs??0,


                            ),
                          );
                          processedItemIds.add(product.itemId);
                        }
                      }

                    } catch (e) {
                      print("Error during productsController loop: $e");
                    }

                    // Final debug log of the full item list
                    print("Final itemsList to send: ${jsonEncode(itemsList.map((e) => e.toJson()).toList())}");

                    // Step 3: Create StockTakePostModel and call API
                    stockTake = StockTakePostModel(
                      masterOperation: 2,
                      branchId: widget.branch_id.toString(),
                      sTOREID: widget.store_id,
                      cREATEDBY: "1",
                      uPDATEDBY: "1",
                      items: itemsList,
                    );
                    int? stockId = await ProductsController().postStockTake(stockTake!, context);
                    print("Stock Id Details :::$stockId");
                    if (widget.edate != null && widget.sdate != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CashSale(
                            addedlist: stockTake,
                            enddate: widget.edate!.toString(),
                            startdate: widget.sdate!.toString(),
                            branch_id: widget.branch_id?.toString(),
                            Store_id: widget.store_id!.toString(),
                            Stock_id: stockId.toString(),

                          ),
                        ),
                      );
                    }
                  },

                  child:
                  const Text('Go to Cash Sale', style: TextStyle(color: Colors.black)),
                ),
              ],
            ),
            const SizedBox(height: 5),
          ],
        ),

      ),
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