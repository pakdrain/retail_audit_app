import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:provider/provider.dart';
import '../../../constants/constants.dart';
import '../../../constants/dropdown_values.dart';
import '../../../controller/Auditorobservationcontrollers.dart';
import '../../../controller/customerdetails_controller.dart';
import '../../../models/Observation_model.dart';
import '../../../models/auditoremarks.dart';
import 'AddObservation.dart';
import 'Update Observation.dart';

class ObservationListScreen extends StatefulWidget {

int? Stock_id;
   ObservationListScreen({this.Stock_id,Key? key,}) : super(key: key);

  @override
  State<ObservationListScreen> createState() => _ObservationListScreenState();
}

class _ObservationListScreenState extends State<ObservationListScreen> {
  List<String> formattedRemarks = [];
  List<String> selectedRemarks = [];
  String concatenatedRemarks = '';
  List<Remarks> auditorRemarksList = [];
  String additionalconcatenatedRemarks = '';
  ConstValues constValue = ConstValues();


  String? customerStatusValue2;

  bool isLoading = true;
  @override
  void initState() {
    super.initState();
    loadCustomerbehiourStatus();
  }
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
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_outlined, size: 15),
        ),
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
            fontFamily: 'avenirMedium.ttf',
          ),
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
                colors: [
                  ConstColors.greenColor,
                  ConstColors.blueColor,
                ],
              ),
            ),
            child:FutureBuilder<List<ObservationModel>>(
              future: Provider.of<ObservationProvider>(context, listen: false).getObservation(widget.Stock_id!),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }

                if (snapshot.hasData) {
                  final observations = snapshot.data ?? [];

                  return SingleChildScrollView(
                    child: Column(
                      children: [
                        const SizedBox(height: 40),
                        Container(
                          height: 55,
                          width: size.width * 0.9,
                          decoration: BoxDecoration(
                            color: ConstColors.amber,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Center(
                            child: Text(
                              "Audit Observations",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 22,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Container(
                          constraints: BoxConstraints(
                            maxHeight: constraints.maxHeight * 0.7,
                          ),
                          padding: const EdgeInsets.all(16),
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: observations.isEmpty
                                    ? const Center(
                                  child: Text('No observations added yet.'),
                                )
                                    : ListView.builder(
                      itemCount: observations.length,
                      // itemExtent: 58,
                      itemBuilder: (context, index) {
                        final observation = observations[index];
                        return ListTile(
                          leading: CircleAvatar(
                            radius: 11,
                            backgroundColor: ConstColors.amber,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(color: Colors.black),
                            ),
                          ),
                          title: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                observation.obsDesc.toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: observation.priority == 'High'
                                      ? Colors.red
                                      : observation.priority == 'medium'
                                      ? Colors.blue
                                      : Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              if (observation.remarks != null &&
                                  observation.remarks!.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 4.0),
                                  child: Text(
                                    "Remarks: ${observation.remarks}",
                                    maxLines: 5,
                                   // overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.grey,
                                      fontStyle: FontStyle.italic,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                    Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  Get.to(
                                    AUDAuditObservationScreen(
                                      priority: observation.priority,
                                      obs_des: observation.obsDesc,
                                      obs_id: observation.obsId,
                                      Stock_id: widget.Stock_id,
                                      remarks: observation.remarks,
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                    Icons.delete, color: Colors.red),
                                onPressed: () {
                                  ObservationProvider().DeleteObservation(
                                    obs_id: observation.obsId,
                                    Stock_id: observation.stockId,
                                  );
                                  setState(() {
                                    Provider.of<ObservationProvider>(
                                        context, listen: false)
                                        .getObservation(widget.Stock_id);
                                  });
                                },
                              ),




                        ],
                          ),

                        );}),),
                              const SizedBox(height: 20),
                              Center(
                                child: SizedBox(
                                  height: 45,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: ConstColors.amber,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      padding: const EdgeInsets.symmetric(horizontal: 40),
                                    ),
                                    onPressed: () {
                                      Navigator.push(context, MaterialPageRoute(builder: (context) => AuditObservationScreen(Stock_id: widget.Stock_id,),));
                                    },
                                    child: const Text(
                                      'Add',
                                      style: TextStyle(color: Colors.black),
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

                // Return a fallback widget if no data and no error
                return const Center(child: Text('No data available.'));
              },
            ),


          );
        },
      ),
    );
  }

}
