import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:retail_audit_app/stock/widget/appbar_widget.dart';

import '../../../repository/stockform/stockform.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';
import '../../CashSale/pages/cashstock.dart';
class Stockform extends StatefulWidget {
   Stockform({super.key, this.branchId, this.storeId, this.fromDate, this.toDate, this.branchname});
  final String? branchId;
   final String? branchname;
  final String? storeId;
  final String? fromDate;
  final String? toDate;
  @override
  State<Stockform> createState() => _StockformState();
}
class _StockformState extends State<Stockform> {
  bool isLoading = false;
  int? auditId;
  List<Map<String, dynamic>> stockData = [];
  TextEditingController _searchController = TextEditingController();
  List<dynamic> filteredProducts = [];
  List<dynamic> allProducts = [];
  @override
  void initState() {
    _searchController = TextEditingController();
    _searchController.addListener(_onSearchChanged); // Add this listener!
    super.initState();
    loadStockData();
  }void _onSearchChanged() {
    if (_searchController.text.isEmpty) {
      setState(() {
        filteredProducts = List.from(allProducts);
      });
    } else {
      setState(() {
        final searchQuery = _searchController.text.toLowerCase();
        filteredProducts = allProducts.where((product) {
          final description = (product['productName'] ?? '').toString().toLowerCase();
          return description.contains(searchQuery);
        }).toList();
      });
    }
  }


  Future<void> loadStockData() async {
    setState(() => isLoading = true);
    final repo = StockFormRepository();
    final response = await repo.fetchStockLedger(
      branchId: widget.branchId.toString(),
      storeId:  widget.storeId.toString(),
      sDate: widget.fromDate.toString(),
      eDate: widget.fromDate.toString(),
    );
    if (response != null) {
      // Sort ascending by itemDesc (A → Z)
      response.items.sort((a, b) => a.itemDesc.compareTo(b.itemDesc));

      stockData = response.items.map((item) {
        return {
          'itemid': item.itemId,
          'productName': item.itemDesc,
          'closingBalance': item.closPacketQty,
          'totalStock': '',
          'difference': 0,
          'controller': TextEditingController(),
        };
      }).toList();
      allProducts = stockData;
      filteredProducts = List.from(allProducts);
    }

    setState(() => isLoading = false);
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: CustomStocktakeAppBar(title1: "Stock Form"),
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
              child:  Center(
                child: RichText(
                  text: TextSpan(
                    text: 'STOCK TAKE:', // first part
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                      fontSize: 13,
                    ),
                    children: <TextSpan>[
                      TextSpan(
                        text: widget.branchname, // second part
                        style: TextStyle(
                          color: Colors.blue, // different color
                          fontWeight: FontWeight.bold, // different weight
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

            ),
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
            buildTable(size),
            Buttons(
              submitName: "Submit",
              cancelName: "Go to Cash",
              isLoading: isLoading,
              onSubmit: () async {

                setState(() => isLoading = true);
                final payload = {
                  "master_operation": 2,
                  "branch_id":  widget.branchId.toString(),
                  "STORE_ID":  widget.storeId.toString(),
                  "CREATED_BY": "1",
                  "UPDATED_BY": "1",
                  "fil_From_date":widget.fromDate.toString(),
                  "fil_to_date":widget.fromDate.toString(),
                  "items": stockData.map((item) {
                    return {
                      "OPERATION": "I",
                      "STOCK_DETAIL_ID": item['stockDetailId'] ?? 0,
                      "ITEM_ID": item['itemid'] ?? 0,
                      "PHYSICAL_QTY": item['physicalStock'] ?? 0,
                      "SALE": item['sale'] ?? 0,
                      "RETURN_QTY": item['return'] ?? 0,
                      "EXPIRE_QTY": item['expiry'] ?? 0,
                      "DAMAGE_QTY": item['damage'] ?? 0,
                      "TOTAL": item['totalStock'] ?? 0,
                      "CLOSING_BALANCE": item['closingBalance'] ?? 0,
                      "TOTAL_STOCK": item['totalStock'] ?? 0,
                      "DIFFERENCE_STOCK": item['difference'] ?? 0,
                      "UOM": "KGS",
                      "ITEM_DESC": item['productName'] ?? '',
                    };
                  }).toList(),
                };
                final repo = StockFormRepository();
                final success = await repo.stockformapply(payload);
                if (success != null) {
                  setState(() {
                    auditId = success.auditId; // if available in response
                  });
                }

                print("auditId: $auditId");
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Cashstock(
                      auditId: auditId,
                      branchId: widget.branchId,
                      storeId: widget.storeId,
                      fromdate: widget.fromDate,
                      todate: widget.toDate,
                    ),
                  ),
                );
              },
                onCancel: () async {
                  final payload = {
                    "master_operation": 2,
                    "branch_id": widget.branchId.toString(),
                    "STORE_ID": widget.storeId.toString(),
                    "CREATED_BY": "1",
                    "UPDATED_BY": "1",
                    "items": stockData.map((item) {
                      return {
                        "OPERATION": "I",
                        "STOCK_DETAIL_ID": item['stockDetailId'] ?? 0,
                        "ITEM_ID": item['itemid'] ?? 0,
                        "PHYSICAL_QTY": item['physicalStock'] ?? 0,
                        "SALE": item['sale'] ?? 0,
                        "RETURN_QTY": item['return'] ?? 0,
                        "EXPIRE_QTY": item['expiry'] ?? 0,
                        "DAMAGE_QTY": item['damage'] ?? 0,
                        "TOTAL": item['totalStock'] ?? 0,
                        "CLOSING_BALANCE": item['closingBalance'] ?? 0,
                        "TOTAL_STOCK": item['totalStock'] ?? 0,
                        "DIFFERENCE_STOCK": item['difference'] ?? 0,
                        "UOM": "KGS",
                        "ITEM_DESC": item['productName'] ?? '',
                      };
                    }).toList(),
                  };

                  final repo = StockFormRepository();
                  final response = await repo.stockformapply(payload);
                  if (response != null) {
                    setState(() {
                      auditId = response.auditId; // if available in response
                    });
                  }

print("auditId: $auditId");
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => Cashstock(
                          auditId: auditId,
                          branchId: widget.branchId,
                          storeId: widget.storeId,
                          fromdate: widget.fromDate,
                          todate: widget.toDate,
                        ),
                      ),
                    );
                  }


            )
          ],
        ),
      ),
    );
  }
  void openStockDialog(Map<String, dynamic> item) {
    final physicalController = TextEditingController(
        text: (item['physicalStock'] ?? '').toString());
    final saleController =
    TextEditingController(text: (item['sale'] ?? '').toString());
    final returnController =
    TextEditingController(text: (item['return'] ?? '').toString());
    final expiryController =
    TextEditingController(text: (item['expiry'] ?? '').toString());
    final damageController =
    TextEditingController(text: (item['damage'] ?? '').toString());

    int totalStock = 0;
    int difference = 0;
    final closingBalance = item['closingBalance'] as int;

    void calculateTotals() {
      final physical = int.tryParse(physicalController.text) ?? 0;
      final sale = int.tryParse(saleController.text) ?? 0;
      final ret = int.tryParse(returnController.text) ?? 0;
      final expiry = int.tryParse(expiryController.text) ?? 0;
      final damage = int.tryParse(damageController.text) ?? 0;

      totalStock = physical + sale + ret + expiry + damage;
      difference = totalStock - closingBalance;
    }

    calculateTotals();

    showDialog(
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
                  Text(item['productName'],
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
                    buildStockInputField("Physical Stock:", physicalController,
                        setState, () {
                          calculateTotals();
                        }),
                    buildStockInputField("Sale:", saleController, setState, () {
                      calculateTotals();
                    }),
                    buildStockInputField("Return:", returnController, setState,
                            () {
                          calculateTotals();
                        }),
                    buildStockInputField("Expiry:", expiryController, setState,
                            () {
                          calculateTotals();
                        }),
                    buildStockInputField("Damage:", damageController, setState,
                            () {
                          calculateTotals();
                        }),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.amber,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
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
                  onPressed: () => Navigator.pop(context), // Cancel
                  child: const Text("Cancel"),
                ),
                ElevatedButton(
                onPressed: () {
            final physical = int.tryParse(physicalController.text) ?? 0;
            final sale = int.tryParse(saleController.text) ?? 0;
            final ret = int.tryParse(returnController.text) ?? 0;
            final expiry = int.tryParse(expiryController.text) ?? 0;
            final damage = int.tryParse(damageController.text) ?? 0;
            final totalStock = physical + sale + ret + expiry + damage;
            final difference = totalStock - (item['closingBalance'] as int);
            item['physicalStock'] = physical;
            item['sale'] = sale;
            item['return'] = ret;
            item['expiry'] = expiry;
            item['damage'] = damage;
            item['totalStock'] = totalStock;
            item['difference'] = difference;
            if (item['controller'] != null && item['controller'] is TextEditingController) {
            (item['controller'] as TextEditingController).text = totalStock.toString();
            }
            Navigator.pop(context);
            this.setState(() {});
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
            child: const Text("Submit"),
            ),

              ],
            );
          },
        );
      },
    );
  }
  Widget buildStockInputField(String label, TextEditingController controller, void Function(void Function()) setState, void Function() calculateTotal) {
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
              onChanged: (_) {
                setState(() {
                  calculateTotal();
                });
              },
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

                borderRadius: BorderRadius.circular(10),

            ),
        //    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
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
              itemCount: filteredProducts.length,   // ✅ must match filteredProducts
              itemBuilder: (context, index) {
                final item = filteredProducts[index]; // ✅ same list here
                final closing = item['closingBalance'] as int? ?? 0;
                final controller = item['controller'] as TextEditingController;

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 1.0, horizontal: 8),
                  child:GestureDetector(
                    onTap: () => openStockDialog(item),
                    child: Row(
                      children: [
                        Expanded(flex: 3,  child:  Align(
                            alignment: Alignment.centerLeft,
                            child:Text(item['productName'],style: TextStyle(
                                color: Colors.white,
                       fontSize: 9
                            )))),
                        Expanded(
                          flex: 2,
                          child: Align(
                            alignment: Alignment.center,
                            child: Text('$closing',style: TextStyle(
                            color: Colors.white,
                                fontSize: 12

                            )),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child:  Align(
                            alignment: Alignment.center,
                            child: TextField(
                              controller: controller,
                              keyboardType: TextInputType.number,
                              style: const TextStyle(           // ✅ text style for user input
                                fontSize: 12,
                                color: Colors.white,
                              ),
                              onChanged: (val) {
                                final total = int.tryParse(val) ?? 0;
                                setState(() {
                                  item['totalStock'] = total;
                                  if (total > 0) {
                                    item['difference'] = total - closing;
                                  } else {
                                    item['difference'] = 0;
                                  }
                                });
                              },
                              decoration: InputDecoration(
                                hintText: 'Enter',
                                hintStyle: TextStyle(
                                  fontSize: 12,
                                  color: Colors.white,
                                ),
                                contentPadding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(color: Colors.amber),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(6),
                                  borderSide: const BorderSide(color: Colors.amber),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // 🔢 Difference
                        Expanded(
                          flex: 2,
                          child: Align(
                            alignment: Alignment.center,
                            child: Text(
                              item['difference'] != null ? '${item['difference']}' : '',
                                style: TextStyle(
                            color: Colors.white,
                                fontSize: 12

                            )
                            ),
                          ),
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
              int totalClosing = 0;
              int totalStockSum = 0;
              int totalDifference = 0;
              for (var item in stockData) {
                final closing = int.tryParse(item['closingBalance'].toString()) ?? 0;
                final totalStock = int.tryParse(item['totalStock'].toString()) ?? 0;
                final diff = totalStock - closing;
                totalClosing += closing;
                totalStockSum += totalStock;
                totalDifference += diff;
              }
              return Container(
                padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 10),

                decoration: BoxDecoration(
                  color: Colors.amber,
                    borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      flex: 3,
                      child: Text('Total:',style: TextStyle(
                          color: Colors.white,
                          fontSize: 12

                      )),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                          alignment: Alignment.center,
                          child: Text('$totalClosing',style: TextStyle(
                              color: Colors.white,
                              fontSize: 12

                          ))),
                    ),
                    Expanded(
                      flex: 2,
                      child:  Align(
                          alignment: Alignment.center,
                          child: Text('$totalStockSum',style: TextStyle(
                              color: Colors.white,
                              fontSize: 12

                          ))),
                    ),
                    Expanded(
                      flex: 2,
                      child: Align(
                          alignment: Alignment.center,
                          child: Text('$totalDifference',style: TextStyle(
                              color: Colors.white,
                              fontSize: 12

                          ))),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}