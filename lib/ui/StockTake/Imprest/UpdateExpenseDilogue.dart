import 'package:flutter/material.dart';
import 'package:retail_audit_app/models/IMprestPostModel.dart';

import '../../../constants/constants.dart';
class YourDialogWidget extends StatefulWidget {
  final int index;
  final Map<String, dynamic> bill;
  final String imprestId;
  final String base64Image;
  final List<Map<String, dynamic>> billsList;
  final List<subdetail> updateSubDetailsList;
  final VoidCallback? onUpdate;
  final int imprestDetId;

  const YourDialogWidget({
    Key? key,
    required this.index,
    required this.bill,
    required this.imprestId,
    required this.base64Image,
    required this.billsList,
    required this.updateSubDetailsList,
    this.onUpdate,
    required this.imprestDetId,
  }) : super(key: key);

  @override
  State<YourDialogWidget> createState() => _YourDialogWidgetState();
}
class _YourDialogWidgetState extends State<YourDialogWidget> {
  // Mock data list
  List<Map<String, dynamic>> _bills = [];

  // These should be provided from outside or initialized properly
  List<dynamic> updatesubdetails = [];

  // Controllers
  final TextEditingController Imprestcontroller = TextEditingController(text: "0");
  final TextEditingController Cashinhandcontroller = TextEditingController(text: "0");
  final TextEditingController ShortExcesscontroller = TextEditingController();

  String? _base64Image; // Local image reference
  String imprest_id = "123"; // You should pass this from parent widget or context

  late TextEditingController descriptionController;
  late TextEditingController amountController;

  @override
  void initState() {
    super.initState();
    descriptionController = TextEditingController(text: widget.bill['description'] ?? '');
    amountController = TextEditingController(text: widget.bill['amount']?.toString() ?? '');
    _base64Image = widget.base64Image;
    _bills = widget.billsList;
    updatesubdetails = widget.updateSubDetailsList;
    imprest_id = widget.imprestId;
    print("This is my imprest detail Id ::::${widget.imprestDetId}");

  }


  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      surfaceTintColor: ConstColors.white,
      child: Container(
        decoration: BoxDecoration(
          color: ConstColors.white,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildHeader(),
            _buildDescriptionRow(),
            _buildAmountRow(),
            const SizedBox(height: 30),
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  // Header Widget
  Widget _buildHeader() => Container(
    padding: const EdgeInsets.all(12),
    decoration: const BoxDecoration(
      color: ConstColors.amber,
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(22),
        topRight: Radius.circular(22),
      ),
    ),
    child: const Text(
      'Update Expense',
      style: TextStyle(
        fontWeight: FontWeight.w500,
        fontSize: 20,
        color: Colors.black,
        fontFamily: "assistant",
      ),
      textAlign: TextAlign.center,
    ),
  );

  // Description input row
  Widget _buildDescriptionRow() => Row(
    children: [
      const SizedBox(width: 10),
      Expanded(flex: 2, child: _buildOutput2Column(label: 'Description')),
      Expanded(
        flex: 3,
        child: _pertonpercentagerow(
          label: '',
          controller1: descriptionController,


          isread1: false,
          keyboardtype: TextInputType.text,
        ),
      ),
      const SizedBox(width: 10),
    ],
  );

  // Amount input row
  Widget _buildAmountRow() => Row(
    children: [
      const SizedBox(width: 10),
      Expanded(flex: 2, child: _buildOutput2Column(label: 'Amount')),
      Expanded(
        flex: 3,
        child: _pertonpercentagerow(
          label: '',
          controller1: amountController,
          isread1: false,
          keyboardtype: TextInputType.number,
          onChanged: (val) => setState(() {
            _calculateshortexcess();
          }),
        ),
      ),
      const SizedBox(width: 10),
    ],
  );

  // Action Buttons
  Widget _buildActionButtons() => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: ConstColors.amber,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 3),
        ),
        onPressed: () {
          setState(() {
            // Update _bills list
            if (_bills.length > widget.index) {
              _bills[widget.index] = {
                'description': descriptionController.text.isNotEmpty
                    ? descriptionController.text
                    : 'No Description',
                'amount': amountController.text,
                'image': _base64Image,
                'imprest_detail_id': widget.imprestDetId,
              };
            } else {
              _bills.add({
                'description': descriptionController.text.isNotEmpty
                    ? descriptionController.text
                    : 'No Description',
                'amount': amountController.text,
                'image': _base64Image,
                'imprest_detail_id': widget.imprestDetId,
              });
            }

            // Update subdetails
            final matchIndex = updatesubdetails.indexWhere(
                  (e) => e.imprestDetId == widget.imprestDetId,
            );

            if (matchIndex != -1) {
              updatesubdetails[matchIndex] = subdetail(
                oPERATION: "KIDU",
                amount: int.tryParse(amountController.text) ?? 0,
                description:descriptionController.text,
                imprestId: imprest_id,
                imprestDetId: widget.imprestDetId.toString(),
                base64image: _base64Image ?? '',
              );
            }

            _calculateshortexcess();
           descriptionController.clear();
            amountController.clear();
          });

          Navigator.pop(context);
        },
        child: const Text(
          'Update',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: ConstColors.black,
            fontFamily: 'Assistant',
          ),
        ),
      ),
      const SizedBox(width: 10),
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text("Cancel"),
      ),
    ],
  );

  Widget _buildOutput2Column({required String label}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(
          label,
          style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              color: ConstColors.black,
              fontFamily: 'Assistant'),
        ),
      ],
    );
  }

  Widget _pertonpercentagerow({
    required String label,
    required TextEditingController controller1,
    required bool isread1,
    required TextInputType keyboardtype,
    void Function(String)? onChanged,
  }) {
    return TextField(
      controller: controller1,
      readOnly: isread1,
      keyboardType: keyboardtype,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }

  int _sumshortexcess() {
    int total = 0;
    for (var bill in _bills) {
      int value = int.tryParse(bill['amount'].toString()) ?? 0;
      if (value > 0) total += (-value);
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

  // Dummy class for subdetail
  dynamic subdetail({
    required String oPERATION,
    required int amount,
    required String description,
    required String imprestId,
    required String imprestDetId,
    required String base64image,
  }) {
    return {
      'OPERATION': oPERATION,
      'amount': amount,
      'description': description,
      'imprestId': imprestId,
      'imprestDetId': imprestDetId,
      'image': base64image,
    };
  }
}
