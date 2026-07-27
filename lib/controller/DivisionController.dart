import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:retail_audit_app/models/DivisionModel.dart';
import 'package:retail_audit_app/models/auditoremarks.dart';
import 'package:retail_audit_app/ui/widgets/reuseable_dropdownbutton.dart';

class DivisionController extends ChangeNotifier {
  bool isLoading = false;
  List<DivisionModel> arCustomersList = [];



  List<ItemFromModel> Itemsfrom = [];

  setLoader(bool value) {
    isLoading = value;
    notifyListeners(); // Notify UI updates
  }

  Future<List<DivisionModel>> getAuditorDivision() async {
    const int maxRetries = 3;
    int retryCount = 0;

    while (retryCount < maxRetries) {
      try {
        setLoader(true);

        // Check for internet connectivity here if needed
        final response = await http
            .get(
          Uri.parse(
              'http://portal.sabirsgroup.com:8184/ords/sabroso_ords/NEW_MODULE/INV_ITEMS'),
        )
            .timeout(
            const Duration(seconds: 10)); // Set a timeout for the request

        final decodedJson = jsonDecode(response.body);

        if (response.statusCode == 200) {
          // Extract the 'items' from the response
          List<dynamic> remarksData = decodedJson['items'];

          // Map each item to the Remarks model
          arCustomersList =
              remarksData.map((e) => DivisionModel.fromJson(e)).toList();
          print("Divisionlist ::::::$arCustomersList");

          notifyListeners(); // Notify listeners to update UI
          return arCustomersList;
        } else {
          // Log the status code and response for debugging
          print('Error: ${response.statusCode} - ${response.body}');
          throw Exception('Failed to load data: ${response.statusCode}');
        }
      } catch (e) {
        retryCount++;
        print('Attempt $retryCount: Exception: $e'); // Log exception message

        // Optional: You can introduce a delay before retrying
        await Future.delayed(const Duration(seconds: 2));

        if (retryCount == maxRetries) {
          // Return an empty list after max retries
          return [];
        }
      } finally {
        setLoader(false);
      }
    }
    return [];
  }

}

// class AuditorRemarksScreen extends StatefulWidget {
//   const AuditorRemarksScreen({super.key});

//   @override
//   _AuditorRemarksScreenState createState() => _AuditorRemarksScreenState();
// }

// class _AuditorRemarksScreenState extends State<AuditorRemarksScreen> {
//   List<Remarks> auditorRemarksList = [];
//   String? selectedRemark;
//   final ApiServiceController apiService = ApiServiceController();

//   @override
//   void initState() {
//     super.initState();
//     _loadRemarks();
//   }

//   Future<void> _loadRemarks() async {
//     List<Remarks> remarks = await apiService.getAuditorRemarksData();
//     setState(() {
//       auditorRemarksList = remarks;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;

//     return Scaffold(
//       appBar: AppBar(title: const Text("Auditor's Remarks")),
//       body: FutureBuilder(
//         future: apiService.getAuditorRemarksData(), // Fetch remarks data
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(
//                 child: CircularProgressIndicator()); // Loading state
//           } else if (snapshot.hasError) {
//             return const Center(
//                 child: Text('Error fetching remarks')); // Error state
//           } else {
//             // Successfully fetched remarks, update the list
//             List<String> formattedRemarks = auditorRemarksList
//                 .asMap()
//                 .entries
//                 .map((entry) =>
//                     '${entry.key + 1}. ${entry.value.remarks}') // Adding numbering
//                 .toList();

//             return Expanded(
//               child: SizedBox(
//                 height: 800,
//                 width: size.width * 0.9,
//                 child: ReusableDropDownField(
//                   dropDownValue: selectedRemark,
//                   dropDownList: formattedRemarks, // Display numbered remarks
//                   label: "Auditor's Remarks",
//                   onChange: (newValue) {
//                     setState(() {
//                       selectedRemark = newValue;
//                     });
//                   },
//                   // Prevent overflow by ellipsizing text
//                 ),
//               ),
//             );
//           }
//         },
//       ),
//     );
//   }
// }
