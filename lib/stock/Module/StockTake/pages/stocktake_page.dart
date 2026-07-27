import 'package:dropdown_textfield/dropdown_textfield.dart';
import 'package:flutter/material.dart';
import 'package:retail_audit_app/stock/Model/divisondata.dart';
import '../../../repository/dropdown/dropdown.dart';
import '../../../widget/appbar_widget.dart';
import '../../../widget/bgcontainer.dart';
import '../../../widget/button_widget.dart';
import '../../../widget/colors.dart';
import 'package:intl/intl.dart';
import '../../../widget/customdropdown.dart';
import '../../StockForm/Pages/stockform.dart';
class StocktakePage extends StatefulWidget {
  const StocktakePage({super.key});
  @override
  State<StocktakePage> createState() => _StocktakePageState();
}class _StocktakePageState extends State<StocktakePage> {
  bool isLoading = false;
  final toDateController = TextEditingController();
  final fromDateController = TextEditingController();
  final BranchController = TextEditingController();
  final StoreController = TextEditingController();
  final DivisonController = TextEditingController();
  List<DropDownValueModel> divisionItems = [];
  List<DropDownValueModel> branchItems = [];
  List<DropDownValueModel> storeItems = []; // NEW
  @override
  void initState() {
    super.initState();
    fetchDivisonDropdownData();
  }
  void fetchDivisonDropdownData() async {
    setState(() => isLoading = true);
    final data = await AuthRepository().fetchDivionData();
    setState(() {
      divisionItems = data;
      isLoading = false;
    });
  }
  void fetchBranchDropdownData( String divisionId) async {
    setState(() => isLoading = true);
    final data = await AuthRepository().fetchBranchData(divisionId);
    setState(() {
      branchItems = data;
      isLoading = false;
    });
  }
  String? selectedBranchId;
  String? selectedBranchName;

  void fetchStoreDropdownData(String branchId) async {
    setState(() {
      isLoading = true;
    });
    final data = await AuthRepository().fetchStoreData(branchId);
    setState(() {
      storeItems = data;
      isLoading = false;
    });
  }
  @override
  void dispose() {
    toDateController.dispose();
    fromDateController.dispose();
    BranchController.dispose();
    StoreController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
   //   appBar:  CustomStocktakeAppBar(title1: "Stock Take Form",),
      body: BackgroundContainer(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 120),
            Container(
              height: 55,
              width: size.width * 0.88,
              decoration: BoxDecoration(
                color: ConstColors.amber,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  "Stock Take",
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500, fontSize: 22),
                ),
              ),
            ),
            const SizedBox(height: 12),
            ReusableDropdownFieldsign(
                items: divisionItems,
                controller: DivisonController,
                hint: "Select Division",
                onChanged: (val) {
                  if (val != null) {
                    fetchBranchDropdownData(val);
                  }
                }
            ),
            const SizedBox(height: 6),
            ReusableDropdownFieldsign(
              items: branchItems,
              controller: BranchController,
              hint: "Select Branch",
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    selectedBranchId = val; // yeh id hogi
                    // yahan branch name nikal lo
                    selectedBranchName = branchItems
                        .firstWhere((item) => item.value == val)
                        .name;
                  });
                  fetchStoreDropdownData(val);
                }
              },
            ),

            const SizedBox(height: 6),
            ReusableDropdownFieldsign(
              items: storeItems,
              controller: StoreController,
              hint: "Select Store",
            ),
            const SizedBox(height: 6),
            ReusableTextwidgetField(
              controller: fromDateController,
              subtitle: "From Date",
              isDateField: true,
              onDatePicked: (pickedDate) {
                final toDate = pickedDate.add(Duration(days: 1));
                toDateController.text = DateFormat('dd-MMM-yy').format(toDate);
              },
            ),
            const SizedBox(height: 6),
            ReusableTextwidgetField(
              controller: toDateController,
              subtitle: "To Date",
              isDateField: true,
              onDatePicked: (pickedDate) {
                final toDate = pickedDate.add(Duration(days: 1));
                toDateController.text = DateFormat('dd-MMM-yy').format(toDate);
              },
            ),
            Buttons(
            submitName: "Submit",
              cancelName: "Cancel",
              isLoading: isLoading,
              onSubmit: () {
                final selectedBranchId = BranchController.text;
                final selectedStoreId = StoreController.text;
                final fromDate = fromDateController.text;
                final toDate = toDateController.text;
                final selectedBranchname = selectedBranchName;
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => Stockform(
                      branchname: selectedBranchname,
                      branchId: selectedBranchId,
                      storeId: selectedStoreId,
                      fromDate: fromDate,
                      toDate: toDate,
                    ),
                  ),
                );
              },
              onCancel: () {

                fromDateController.clear();
                toDateController.clear();
              },
            ),
          ],
        ),
      ),
    );
  }
}
