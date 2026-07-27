import 'package:flutter/material.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/ui/StockTake/Report/ReportHome.dart';

import '../../../constants/constants.dart';
import '../../../constants/dropdown_values.dart';
import '../../../controller/Auditorobservationcontrollers.dart';
import '../../../controller/customerdetails_controller.dart';
import '../../../models/auditoremarks.dart';
import 'getAuditorObservationlist.dart';

class AUDAuditObservationScreen extends StatefulWidget {
  int? obs_id;
  String? obs_des;
  String? priority;
  int? Stock_id;
  String? remarks;   // ✅ new

  AUDAuditObservationScreen({
    this.obs_id,
    this.obs_des,
    this.priority,
    this.Stock_id,
    this.remarks,     // ✅ constructor updated
    Key? key,
  }) : super(key: key);

  @override
  State<AUDAuditObservationScreen> createState() => _AUDAuditObservationScreenState();
}


class _AUDAuditObservationScreenState extends State<AUDAuditObservationScreen> {
  final TextEditingController observationController = TextEditingController();
  String ?priority;
  final List<Map<String, dynamic>> observations = [];
  List<String> formattedRemarks = [];
  List<String> selectedRemarks = [];
  String concatenatedRemarks = '';
  List<Remarks> auditorRemarksList = [];
  String additionalconcatenatedRemarks = '';
  ConstValues constValue = ConstValues();
  String? initialRemarks;   // ✅ new

  String? customerStatusValue2;

  bool isLoading = true;

  Future<void> loadCustomerbehiourStatus() async {
    final repo = CustomersDetailsController();
    try {
      final result = await repo.fetchobservationreamrksStatus();
      setState(() {
        formattedRemarks = result
            .map((e) => e.displayValue ?? '')
            .where((e) => e.isNotEmpty)
            .toList();
        isLoading = false;
      });
    }    catch (e) {
      setState(() {
        isLoading = false;
      });
      print("Error: $e");
    }
  }
@override
  void initState() {
     priority=widget.priority;

     observationController.text=widget.obs_des.toString();
    // TODO: implement initState
    super.initState();
     String? initialRemarks;   // ✅ new
     loadCustomerbehiourStatus();
  }
  void addObservation() {
    if (observationController.text.isNotEmpty && priority != null) {
      context.read<ObservationProvider>().UpdateObservation(
        Operation: "OBI",
        priority:  priority,
        text: observationController.text,
        obs_id: widget.obs_id!,
      );
      observationController.clear();
      priority != null;

      // Navigator.push(
      //   context,
      //   MaterialPageRoute(builder: (context) =>  ObservationListScreen(Stock_id: widget.Stock_id,)),
      // );
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ReportHomeScreen(),));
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
          "Audit Observation",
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
              child: Column(
                children: [       SizedBox(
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
                        child: Text(
                          "Audit Observation",
                          style: TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.w500,
                              fontSize: 22,
                              fontFamily: 'Assistant-VariableFont_wght.ttf'),
                        ),
                      )),
                  const SizedBox(height: 20),
                  Container(
                    height: 500,
                    padding: const EdgeInsets.all(16),
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextField(
                          controller: observationController,
                          maxLines: 4,
                          decoration: const InputDecoration(
                            hintText: 'Enter your observation...',
                            border: InputBorder.none,
                          ),
                        ),
                        Column(
                            children: [
                              SizedBox(
                                width: size.width * 0.9,
                                child: MultiSelectDialogField<String>(
                                  items: formattedRemarks
                                      .map((remark) => MultiSelectItem<String>(remark, remark))
                                      .toList(),
                                  title: const Text("Auditor Remarks"),
                                  selectedColor: Colors.blueAccent,
                                  initialValue: initialRemarks != null && initialRemarks!.isNotEmpty
                                      ? initialRemarks!.split('; ') // ✅ remarks ko split karke select kar dena
                                      : [],
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color: Colors.grey.shade300,
                                      width: 1,
                                    ),
                                  ),
                                  buttonIcon: const Icon(
                                    Icons.arrow_drop_down,
                                    color: Colors.grey,
                                  ),
                                  buttonText: const Text(
                                    "Auditor Remarks",
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontFamily: 'avenirMedium.ttf',
                                      color: Colors.black54,
                                    ),
                                  ),
                                  searchable: true,
                                  onConfirm: (values) {
                                    setState(() {
                                      selectedRemarks = values.cast<String>();
                                      concatenatedRemarks = selectedRemarks.join('; ');
                                      print("Updated remarks: $concatenatedRemarks");
                                    });
                                  },
                                  chipDisplay: MultiSelectChipDisplay(
                                    onTap: (value) {
                                      setState(() {
                                        selectedRemarks.remove(value);
                                      });
                                    },
                                  ),
                                ),


                              ),
                            ]),
                        const SizedBox(height: 90),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Radio<String>(
                              value: 'Low',
                              groupValue: priority,
                              onChanged: (value) => setState(() => priority = value!),
                            ),
                            const Text('Low'),
                            Radio<String>(
                              value: 'Medium',
                              groupValue: priority,
                              onChanged: (value) => setState(() => priority = value!),
                            ),
                            const Text('Medium'),
                            Radio<String>(
                              value: 'High',
                              groupValue: priority,
                              onChanged: (value) => setState(() => priority = value!),
                            ),
                            const Text('High'),
                          ],
                        ),
                        Center(
                          child:  Container(
                            height:45,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: ConstColors.amber,
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  padding:
                                  const EdgeInsets.symmetric(horizontal: 40, ),
                                ),
                                onPressed: addObservation,
                                child:
                                const Text('Update', style: TextStyle(color: Colors.black)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }
      ),
    );
  }
}
// import 'package:flutter/material.dart';
//
// class AuditObservationScreen extends StatefulWidget {
//   const AuditObservationScreen({Key? key}) : super(key: key);
//
//   @override
//   State<AuditObservationScreen> createState() => _AuditObservationScreenState();
// }
//
// class _AuditObservationScreenState extends State<AuditObservationScreen> {
//   final TextEditingController observationController = TextEditingController();
//   String? priority;
//   final List<Map<String, dynamic>> observations = [];
//
//   void addObservation() {
//     if (observationController.text.isNotEmpty && priority != null) {
//       setState(() {
//
//         observations.add({
//           'text': observationController.text,
//           'priority': priority,
//         });
//         observationController.clear();
//         priority = null;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Audit Observation'),
//         backgroundColor: Colors.amber,
//         centerTitle: true,
//       ),
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             colors: [Colors.blue, Colors.green],
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//           ),
//         ),
//         child: Column(
//           children: [
//             const SizedBox(height: 20),
//             Container(
//               padding: const EdgeInsets.all(16),
//               margin: const EdgeInsets.symmetric(horizontal: 20),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   TextField(
//                     controller: observationController,
//                     maxLines: 4,
//                     decoration: const InputDecoration(
//                       hintText: 'Enter your observation...',
//                       border: InputBorder.none,
//                     ),
//                   ),
//                   const SizedBox(height: 10),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     children: [
//                       Radio<String>(
//                         value: 'Low',
//                         groupValue: priority,
//                         onChanged: (value) => setState(() => priority = value),
//                       ),
//                       const Text('Low'),
//                       Radio<String>(
//                         value: 'Medium',
//                         groupValue: priority,
//                         onChanged: (value) => setState(() => priority = value),
//                       ),
//                       const Text('Medium'),
//                       Radio<String>(
//                         value: 'High',
//                         groupValue: priority,
//                         onChanged: (value) => setState(() => priority = value),
//                       ),
//                       const Text('High'),
//                     ],
//                   ),
//                   Center(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(backgroundColor: Colors.amber),
//                       onPressed: addObservation,
//                       child: const Text('Submit'),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             // const SizedBox(height: 20),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
