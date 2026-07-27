// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import '../../constants/constants.dart';
// class AvailabilitySalesPerson extends StatefulWidget {
//   const AvailabilitySalesPerson({super.key});
//   @override
//   State<AvailabilitySalesPerson> createState() => _AvailabilitySalesPersonState();
// }
// class _AvailabilitySalesPersonState extends State<AvailabilitySalesPerson> {
//   TextEditingController searchController = TextEditingController();
//   String search = '';
//   // Create a list of sales persons
//   List<String> salesPersons = [
//     'Ali', 'John', 'Emma', 'Michael', 'Sophia',
//     'Daniel', 'Emily', 'David', 'Sarah', 'Matthew'
//     // Add more names here
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//           toolbarHeight: 40,
//           leading: IconButton(onPressed: (){
//             Navigator.pop(context);
//           }, icon: Icon(Icons.arrow_back_ios_new_outlined,size: 15,)),
//           automaticallyImplyLeading: false,
//           backgroundColor: ConstColors.greenColor,
//           elevation: 0.0,
//           iconTheme: const IconThemeData(color: Colors.white),
//           title: Text('Availability Sales Person',style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf',fontSize: 16 ),),
//       ),
//       body: LayoutBuilder(
//           builder: (BuildContext context, BoxConstraints constraints){
//             return Container(
//               height: constraints.maxHeight,
//               width: constraints.maxWidth,
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   begin: Alignment.bottomCenter,
//                   end: Alignment.topCenter,
//                   tileMode: TileMode.mirror,
//                   colors: [
//                     ConstColors.greenColor,
//                     ConstColors.blueColor,
//                   ],
//                 ),
//               ),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Container(
//                       decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(8),
//                         //  border: Border.all(color: Colors.black, width: 2),
//                           color: Colors.white,
//                           boxShadow: [
//                             BoxShadow(
//                                 color: Colors.grey,
//                                 blurRadius: 10,
//                                 spreadRadius: 1,
//                                 offset: Offset(0,0),
//                                 blurStyle: BlurStyle.outer
//                             )
//                           ]
//                       ),
//                       child: TextFormField(
//                         controller: searchController,
//                         decoration: InputDecoration(
//                           hintText: '  Search the Sale Persons',
//                           hintStyle: TextStyle(fontFamily: 'avenirMedium.ttf',),
//                         ),
//                         onChanged: (String? value){
//                           print(value);
//                           setState(() {
//                             search = value.toString();
//                           });
//                         },
//                       ),
//                     ),
//                   ),
//                   Expanded(
//                     child: Padding(
//                       padding: const EdgeInsets.only(left: 10, right: 10, bottom: 6, top: 6),
//                       child: ListView.builder(
//                           itemCount: salesPersons.length,
//                           itemBuilder: (context, index){
//                             late String position = index.toString();
//                             if(searchController.text.isEmpty){
//                               return ListTile(
//                                 title: Container(
//                                   decoration: BoxDecoration(
//                                       borderRadius: BorderRadius.circular(8),
//                                      // border: Border.all(color: Colors.black, width: 2),
//                                       color: Colors.white,
//                                       boxShadow: [
//                                         BoxShadow(
//                                             color: Colors.grey,
//                                             blurRadius: 10,
//                                             spreadRadius: 1,
//                                             offset: Offset(0,0),
//                                             blurStyle: BlurStyle.outer
//                                         )
//                                       ]
//                                   ),
//                                   child: Padding(
//                                     padding: const EdgeInsets.all(10),
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.start,
//                                       children: [
//                                         Text(index.toString(), style: TextStyle(color: Colors.black,fontFamily: 'avenirMedium.ttf', fontSize: 16)),
//                                         Expanded(child: Text(" " + salesPersons[index], textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontFamily: 'avenirMedium.ttf', fontSize: 16),)),
//                                       ],
//                                     ),
//                                   ),
//                                 ),
//                                 //subtitle: Text('Sale Persons', textAlign: TextAlign.center,),
//                               );
//                             }else if(position.toLowerCase().contains(searchController.text.toLowerCase())){
//                               return ListTile(
//                                 title: Row(
//                                   mainAxisAlignment: MainAxisAlignment.start,
//                                   children: [
//                                     Text(index.toString(), style: TextStyle(color: Colors.black,fontFamily: 'avenirMedium.ttf',)),
//                                     Expanded(child: Text(" " + salesPersons[index], textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontFamily: 'avenirMedium.ttf',),)),
//                                   ],
//                                 ),
//                                 // subtitle: Text('Sale Persons', textAlign: TextAlign.center,),
//                               );
//                             }else {
//                               return Container();
//                             }
//                           }
//                       ),
//                     ),
//                   )
//                 ],
//               ),
//             );
//           }
//       ),
//     );
//    }
// }


import 'package:flutter/material.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import '../../controller/auditor_controller.dart';
import '../../models/Auditor_model.dart';

class FilterAvailability extends StatefulWidget {
  FilterAvailability({
    this.cutomer,
    this.sales_persons,
    super.key});
  List<Availability_cust> ? cutomer;
  List<Availability_Sp> ? sales_persons;
  @override
  State<FilterAvailability> createState() => _FilterAvailabilityState();
}

class _FilterAvailabilityState extends State<FilterAvailability> {
  @override
  void initState() {
    Provider.of<AuditorController>(context, listen: false)
        .getAvailabilityCust();
    Provider.of<AuditorController>(context, listen: false)
        .getAvailabilitySp();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        toolbarHeight: 40,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new_outlined,size: 15,)),
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        backgroundColor: ConstColors.greenColor,
        title: Text(
          widget.sales_persons != null ? "Availability SalesPerson":  "Availability Customer",
            style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf',fontSize: 16 )
        ),
      ),
      body:LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return Container(
              height: double.maxFinite,
              decoration: BoxDecoration(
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
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: ListView.builder(
                    itemCount: widget.sales_persons?.length ??
                        widget.cutomer?.length,
                    itemBuilder: (context, index) {
                      final cus = widget.cutomer?[index];
                      final sp = widget.sales_persons?[index];
                      return SizedBox(
                        height: 60,
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          color: ConstColors.white,
                          child: Padding(
                            padding: const EdgeInsets.all(8),
                            child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("${index+1}",style: const TextStyle(
                                      fontSize: 18,fontFamily: 'avenirMedium.ttf',
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black),),
                                  SizedBox(
                                    width: MediaQuery
                                        .of(context)
                                        .size
                                        .width * 0.6,
                                    child: Text(
                                      sp?.salesPersonName ??
                                          cus?.customerName ?? '0',
                                      maxLines: 3,
                                      textAlign: TextAlign.start,
                                      style: const TextStyle(
                                          fontSize: 14,fontFamily: 'avenirMedium.ttf',
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black),
                                    ),
                                  ),
                                  Text(
                                    sp?.salesPerson.toString() ??
                                        cus?.customer.toString() ?? '0',
                                    maxLines: 3,
                                    textAlign: TextAlign.start,
                                    style: const TextStyle(
                                        fontSize: 14,fontFamily: 'avenirMedium.ttf',
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black),
                                  ),
                                ]
                            ),
                          ),
                        ),
                      );
                    }),
              ),
            );
          }
      ),
    );
  }
  Widget myText(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, fontFamily: 'avenirMedium.ttf',color: Colors.black),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.5,
            child: Text(
              description,
              maxLines: 3,
              textAlign: TextAlign.end,
              style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

}