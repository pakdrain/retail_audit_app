import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../repository/cashform/cashform.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';
import '../../imprest/pages/imprest.dart';
import '../widget/dialogbox.dart';
class Cashstock extends StatefulWidget {
  final int? auditId;
  final String? branchId;
  final String? storeId;
  final String? fromdate;
  final String? todate;
  const Cashstock({super.key, this.auditId, this.branchId, this.storeId, this.fromdate, this.todate});
  @override
  State<Cashstock> createState() => _CashstockState();
}
class _CashstockState extends State<Cashstock> {
  bool isLoading = false;
  List<Map<String, dynamic>> stockData = [];
  @override
  void initState() {
    super.initState();
    loadCashData();
  }
  Future<void> loadCashData() async {
    setState(() => isLoading = true);
    final repo = CashFormRepository();
    final response = await repo.fetchCashLedger(
      branchId: widget.branchId.toString(),
      sDate: widget.fromdate.toString(),
      eDate:  widget.todate.toString(),
    );
    if (response != null) {
      response.items.sort((a, b) =>
          (b.cashSale ?? 0).toDouble().compareTo((a.cashSale ?? 0).toDouble()));
      stockData = response.items.map((item) {
        return {
          'itemid': item.customerNo,
          'productName': item.customerName,
          'closingBalance': item.cashSale != null
              ? (item.cashSale as num).toDouble()
              : 0.0,
          'totalStock': '',
          'difference': 0,
          'controller': TextEditingController(),
        };
      }).toList();
    }
    setState(() => isLoading = false);
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
  //    appBar: CustomStocktakeAppBar(title1: "Cash Sale"),
      body: BackgroundContainer(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : stockData.isEmpty
            ? const Center(child: Text("No data available"))
            : Column(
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
                  "Cash Sale",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 6),
            buildTable(size),
            Buttons(
              submitName: "Submit",
              cancelName: "Imprest",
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
                  "branch_id": widget.branchId.toString(),
                  "STORE_ID": widget.storeId.toString(),
                  "CREATED_BY": "1",
                  "UPDATED_BY": "1",
                  "CASH_DIFFER": totalDifference.toStringAsFixed(0),
                  "CASH_IN_HAND": totalStockSum.toStringAsFixed(0),
                  "IMPREST": totalClosing.toStringAsFixed(0),
                  "items": stockData.map((item) {
                    return {
                      "stock_id": widget.auditId,
                      "OPERATION": "K",
                      "STOCK_DETAIL_ID": item['stockDetailId'] ?? 0,
                      "customer_id": item['itemid'] ?? 0,
                      "cash_balance": item['closingBalance'] ?? 0,
                      "imprest": item['totalStock'] ?? 0,
                      "difference": item['difference'] ?? 0,
                      "customer_name": item['productName'] ?? '',
                      "detailsitems": (item['addLessList'] as List<Map<String, dynamic>>?)?.map((e) {
                        return {
                          "OPERATION": e["OPERATION"] ?? "KD",
                          "amount": e["amount"],
                          "description": e["description"] ?? e["title"] ?? "",
                          "CASH_DET_ID": e["CASH_DET_ID"] ?? 0,
                          "CASH_SALE_ID": e["CASH_SALE_ID"] ?? e["CASH_ID"] ?? 0,
                          "image": e["image1"] ?? e["image"] ?? ""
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
                  "items": stockData.map((item) {
                    return {
                      "stock_id": widget.auditId,
                      "OPERATION": "K",
                      "STOCK_DETAIL_ID": item['stockDetailId'] ?? 0,
                      "customer_id": item['itemid'] ?? 0,
                      "cash_balance": item['closingBalance'] ?? 0,
                      "imprest": item['totalStock'] ?? 0,
                      "difference": item['difference'] ?? 0,
                      "customer_name": item['productName'] ?? '',
                      "detailsitems": (item['addLessList'] as List<Map<String, dynamic>>?)?.map((e) {
                        return {
                          "OPERATION": e["OPERATION"] ?? "KD",
                          "amount": e["amount"],
                          "description": e["description"] ?? e["title"] ?? "",
                          "CASH_DET_ID": e["CASH_DET_ID"] ?? 0,
                          "CASH_SALE_ID": e["CASH_SALE_ID"] ?? e["CASH_ID"] ?? 0,
                          "image1": e["image1"] ?? e["image"] ?? ""
                        };
                      }).toList() ?? [],

                    };
                  }).toList(),
                };
                final repo = CashFormRepository();
                final success = await repo.Cashformapply(payload);
    Navigator.push(
    context,
    MaterialPageRoute(
    builder: (_) => Imprestform(
    auditId: widget.auditId ?? 0,
    branchId: widget.branchId,
    storeId: widget.storeId,
    ),
    ),
    );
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
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3.0, horizontal: 8),
                  child:GestureDetector(
                    onTap: () async {
                      await openStockDialog(context, item, () {
                        setState(() {});
                      });
                    },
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
                            child: Text(closing.toStringAsFixed(0),style: TextStyle(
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
                              style: const TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                              onChanged: (val) {
                                setState(() {
                                  final total = int.tryParse(val) ?? 0;
                                  item['totalStock'] = total;
                                  item['difference'] = total - closing;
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
}