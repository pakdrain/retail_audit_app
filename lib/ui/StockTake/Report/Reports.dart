import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../constants/constants.dart';
import '../../../controller/Auditorobservationcontrollers.dart';

class ReportScreen extends StatefulWidget {


    ReportScreen({Key? key}) : super(key: key);

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  final List<Map<String, String>> products = [
    {
      'name': 'CRISPY CHICKEN STRIPS 600g',
      'uom': 'PKT',
      'cbal': '500',
      'tstock': '300',
      'diff': '200',
      'price':'400',
      'Physical Stock':'102',
      'return':'12',
      'Sale':'1',
      'damaged':'9',
      "expire":"1"
    },
    {
      'name': 'Nuggets 1000',
      'uom': 'PKT',
      'cbal': '500',
      'tstock': '300',
      'diff': '200',
      'price':'300',
      'Physical Stock':'802',
      'return':'08',
      'Sale':'13',
      'damaged':'14',
      "expire":"3"
    },
    {
      'name': 'Kabab 500',
      'uom': 'PKT',
      'cbal': '500',
      'tstock': '300',
      'diff': '200',
      'price':'600',
      'Physical Stock':'602',
      'return':'07',
      'Sale':'5',
      'damaged':'3',
      "expire":"6"
    },
    {
      'name': 'Kabab 1000',
      'uom': 'PKT',
      'cbal': '508',
      'tstock': '309',
      'diff': '260',
      'price':'700',
      'Physical Stock':'902',
      'return':'04',
      'Sale':'30',
      'damaged':'1',
      "expire":"10"
    },
    {
      'name': 'Donets 500',
      'uom': 'PKT',
      'cbal': '590',
      'tstock': '330',
      'diff': '280',
      'price':'800',
      'Physical Stock':'120',
      'return':'03',
      'Sale':'2',
      'damaged':'7',
      "expire":"5"
    },
  ];

    TextEditingController Imprestcontroller = TextEditingController();

    TextEditingController Cashinhandcontroller = TextEditingController();

    TextEditingController billcontroller = TextEditingController();

    TextEditingController ShortExcesscontroller = TextEditingController();

    TextEditingController descriptioncontroller = TextEditingController();

    TextEditingController amountcontroller = TextEditingController();

    final ImprestNode1 = FocusNode();

    final CashinhandNode2 = FocusNode();

    final billNode3 = FocusNode();

    final ShortExcessNode1 = FocusNode();

    final descriptionNode2 = FocusNode();

    final amountNode3 = FocusNode();

    String fromDate = "";

    String toDate = "";

    @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final observations = context.watch<ObservationProvider>().observations;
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
          "Report",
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
                colors: [
                  ConstColors.greenColor,
                  ConstColors.blueColor,
                ],
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 40),
                  // Container(
                  //   height: 34,
                  //
                  //   width: size.width * 0.9,
                  //   decoration: BoxDecoration(
                  //     color: ConstColors.amber,
                  //     borderRadius: BorderRadius.circular(12),
                  //   ),
                  //   child: const Center(
                  //     child: Text(
                  //       "Report",
                  //       style: TextStyle(
                  //         color: Colors.black,
                  //         fontWeight: FontWeight.w500,
                  //         fontSize: 22,
                  //         fontFamily: 'Assistant-VariableFont_wght.ttf',
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Container(
                        height: 35,
                        width: size.width * 0.9,
                        // padding:const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          color: ConstColors.amber,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Center(
                          child: Text(
                            "Report",
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                                fontSize: 20,
                                fontFamily: 'Assistant-VariableFont_wght.ttf'),
                          ),
                        )),
                  ),
                  // Padding(
                  //   padding: const EdgeInsets.only(left: 16,right: 16),
                  //   child: Row(
                  //     mainAxisAlignment: MainAxisAlignment.center,
                  //     children: [
                  //       Container(
                  //         height: 30,
                  //         width: 150,
                  //         decoration: BoxDecoration(
                  //           borderRadius: BorderRadius.circular(9),
                  //           color: ConstColors.greyColor2,
                  //         ),
                  //         child: Center(child: Text("From Date ",
                  //           style: TextStyle(color: ConstColors.black,
                  //               fontSize: 9,
                  //               fontWeight: FontWeight.w600),)),
                  //       ),
                  //       SizedBox(width: 10,),
                  //       Container(
                  //         height: 30,
                  //         width: 150,
                  //         decoration: BoxDecoration(
                  //           borderRadius: BorderRadius.circular(9),
                  //           color: ConstColors.greyColor2,
                  //         ),
                  //         child: Center(child: Text("To Date ",
                  //           style: TextStyle(color: ConstColors.black,
                  //               fontSize: 9,
                  //               fontWeight: FontWeight.w600),)),
                  //       ),
                  //     ],
                  //   ),
                  // ),
                  Padding(
                    padding: const EdgeInsets.only(left: 16, right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2101),
                            );
                            if (pickedDate != null) {
                              setState(() {
                                fromDate = "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                              });
                            }
                          },
                          child: Container(
                            height: 30,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9),
                              color: ConstColors.greyColor2,
                            ),
                            child: Center(
                              child: Text(
                                fromDate.isEmpty ? "From Date" : fromDate,
                                style: TextStyle(
                                  color: ConstColors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        GestureDetector(
                          onTap: () async {
                            DateTime? pickedDate = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2000),
                              lastDate: DateTime(2101),
                            );
                            if (pickedDate != null) {
                              setState(() {
                                toDate = "${pickedDate.day}-${pickedDate.month}-${pickedDate.year}";
                              });
                            }
                          },
                          child: Container(
                            height: 30,
                            width: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(9),
                              color: ConstColors.greyColor2,
                            ),
                            child: Center(
                              child: Text(
                                toDate.isEmpty ? "To Date" : toDate,
                                style: TextStyle(
                                  color: ConstColors.black,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10,),
                  Padding(
                    padding: const EdgeInsets.only(left: 16,right: 16),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 30,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            color: ConstColors.greyColor2,
                          ),
                          child: Center(child: Text("Branch ",
                            style: TextStyle(color: ConstColors.black,
                                fontSize: 9,
                                fontWeight: FontWeight.w600),)),
                        ),
                        SizedBox(width: 10,),
                        Container(
                          height: 30,
                          width: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(9),
                            color: ConstColors.greyColor2,
                          ),
                          child: Center(child: Text("Status",
                            style: TextStyle(color: ConstColors.black,
                                fontSize: 9,
                                fontWeight: FontWeight.w600),)),
                        ),
                      ],
                    ),
                  ),
                  // SizedBox(height: 5,),
                  const SizedBox(height: 20),
                  Container(
                    constraints: BoxConstraints(
                      maxHeight: constraints.maxHeight*1.3,
                    ),
                    // padding: const EdgeInsets.all(16),
                    // margin: const EdgeInsets.symmetric(horizontal: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(1),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [

                        Expanded(
                          child: observations.isEmpty
                              ? const Center(
                            child: Text(
                              'No observations added yet.',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
                            ),
                          )
                              : SingleChildScrollView(
                                child: SizedBox(
                                                            height: 200,
                                  child: ListView.builder(
                                                              itemCount: observations.length,
                                                              padding: EdgeInsets.zero,
                                                              itemExtent: 35,
                                                              itemBuilder: (context, index) {
                                  final observation = observations[index];
                                  return ListTile(
                                    leading: Text(
                                      '${index + 1}',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: observation.priority == 'High'
                                            ? Colors.red
                                            : observation.priority == 'Medium'
                                            ? Colors.blue
                                            : Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),),

                                    title: Text(
                                      observation.obsDesc.toString(),
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: observation.priority == 'High'
                                            ? Colors.red
                                            : observation.priority == 'Medium'
                                            ? Colors.blue
                                            : Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                                              },
                                                            ),
                                ),
                              ),
                        ),
                        Container(
                          // color: ConstColors.amber,
                          // padding: const EdgeInsets.symmetric(vertical: 8.0),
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
                                width: 40,
                              ),
                              Text('UOM',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Assistant-VariableFont_wght.ttf')),
                              SizedBox(
                                width: 30,
                              ),
                              Text('C.Bal',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Assistant-VariableFont_wght.ttf')),
                              SizedBox(
                                width: 10,
                              ),
                              Text('T. Stock',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Assistant-VariableFont_wght.ttf')),
                              SizedBox(
                                width: 15,
                              ),
                              Text('Diff.',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontFamily: 'Assistant-VariableFont_wght.ttf')),
                            ],
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child: ListView.builder(
                            itemCount: products.length,
                            itemBuilder: (context, index) {
                              final product = products[index];

                              return Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                                  child: GestureDetector(
                                    onTap: () {


                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                                      children: [
                                        Expanded(
                                            flex: 3,
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 10),
                                              child: Text(
                                                product['name']!.length > 26
                                                    ? product['name']!.substring(0, 26) +
                                                    '...'
                                                    : product['name']!,
                                                overflow: TextOverflow.ellipsis,
                                                style: TextStyle(
                                                    fontSize: 9,
                                                    color: ConstColors.black),
                                              ),
                                            )),
                                        Expanded(
                                          flex: 1,
                                          child: Text(product['uom']!,
                                              style: TextStyle(
                                                  fontSize: 9, color: ConstColors.black)),
                                        ),
                                        // SizedBox(width: 15,),
                                        Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 10),
                                              child: Text(product['cbal']!,
                                                  style: TextStyle(
                                                      fontSize: 9,
                                                      color: ConstColors.black)),
                                            )),
                                        Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 10),
                                              child: Text(product['tstock']!,
                                                  style: TextStyle(
                                                      fontSize: 9,
                                                      color: ConstColors.black)),
                                            )),
                                        Expanded(
                                            flex: 1,
                                            child: Padding(
                                              padding: const EdgeInsets.only(left: 20),
                                              child: Text(product['diff']!,
                                                  style: TextStyle(
                                                      fontSize: 9,
                                                      color: ConstColors.black)),
                                            )),
                                      ],
                                    ),
                                  ));
                            },
                          ),
                        ),
                        // const SizedBox(height: 20),
                        Padding(
                          padding: const EdgeInsets.only(left: 16,right: 16,bottom: 16),
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(0),
                            border:  Border.all(color: ConstColors.black,width: 1.0)
                            ),

                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Container(
                                      height: 35,
                                      width: size.width * 0.9,
                                      // padding:const EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: ConstColors.amber,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Imprest",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20,
                                              fontFamily: 'Assistant-VariableFont_wght.ttf'),
                                        ),
                                      )),
                                ),
                                //imprest
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 30,
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: _buildOutput2Column(
                                            label: 'Imprest')),
                                    Expanded(
                                        flex: 1,
                                        child: SizedBox()),
                                    Expanded(
                                        flex: 5,
                                        child: _pertonpercentagerow(
                                            focusnode: ImprestNode1,
                                            nextFocusNode: CashinhandNode2,
                                            label: '',
                                            controller1: Imprestcontroller,
                                            context: context,
                                            isread1: false)),
                                    SizedBox(width: 10),

                                    SizedBox(width: 20),
                                    // Expanded(
                                    //   flex: 2,
                                    //   child: SizedBox(
                                    //     // width: 200,
                                    //   ),
                                    // )
                                  ],
                                ),
                                //cash in hand
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 30,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // _showDenominationDialog();
                                      },
                                      child: Expanded(
                                          flex: 4,
                                          child: _buildOutput2Column(
                                              label: 'Cash In Hand')),
                                    ),
                                    SizedBox(width: 20,),
                                    Expanded(
                                        flex: 1,
                                        child: SizedBox()),
                                    // SizedBox(width: 15),
                                    Expanded(
                                        flex: 5,
                                        child: _pertonpercentagerow(
                                          context: context,
                                          label: '',
                                          controller1: Cashinhandcontroller,
                                          focusnode: CashinhandNode2,
                                          nextFocusNode: billNode3,
                                          isread1: true,

                                        )),
                                    SizedBox(width: 10),

                                    SizedBox(width: 20),

                                    // SizedBox(width: 50),
                                    // Expanded(
                                    //   flex: 2,
                                    //   child: SizedBox(
                                    //     // width: 200,
                                    //   ),
                                    // )
                                  ],
                                ),
                                //bill

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 30,
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: _buildOutput2Column(label: 'Bill' ??
                                            descriptioncontroller.text)),
                                    // Expanded(
                                    //     flex: 1,
                                    //     child: SizedBox()),
                                   SizedBox(width: 25,),
                                    Expanded(
                                        flex: 5,
                                        child: _pertonpercentagerow(
                                          context: context,
                                          focusnode: billNode3,
                                          nextFocusNode: ShortExcessNode1,
                                            label: '',
                                            controller1: amountcontroller,
                                            isread1: false)),
                                    SizedBox(width: 30),
                                  ],
                                ),
                                SizedBox(height: 10,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(width: 30,),
                                    Expanded(
                                        flex: 5,
                                        child: _buildOutput2Column(
                                            label: 'Short/Excess')),
                                    // Expanded(
                                    //     flex: 1,
                                    //     child: SizedBox()),
                                    SizedBox(width: 10,),
                                    Expanded(
                                      flex: 5,
                                      child:TextFormField(
                                        controller: ShortExcesscontroller,
                                        textAlign: TextAlign.center,
                                        focusNode: ShortExcessNode1,
                                        // onFieldSubmitted: (_) {
                                        //   if (nextFocusNode != null) {
                                        //     FocusScope.of(context).requestFocus(nextFocusNode);
                                        //   } else {
                                        //     FocusScope.of(context)
                                        //         .unfocus(); // Hide keyboard if no next field
                                        //   }
                                        // },
                                        keyboardType: TextInputType.phone,
                                        onChanged: (value) {
                                          // setState(() {
                                          //   // _calculateTotal(denominations[index]['denomination'], index, value);
                                          //
                                          // });
                                        },
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(vertical: 4.0),
                                          border: OutlineInputBorder(),
                                          isDense: true,
                                        ),
                                      ),),
                                    SizedBox(width: 30,),
                                  ],
                                ),
                                SizedBox(height: 10,),
                              ],
                            ),
                          ),
                        ),
                        // SizedBox(height: 10,),
                        Padding(
                          padding: const EdgeInsets.only(left: 16,right: 16,bottom: 16),
                          child: Container(
                            padding: const EdgeInsets.all(16.0),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(0),
                                border:  Border.all(color: ConstColors.black,width: 1.0)
                            ),

                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(16.0),
                                  child: Container(
                                      height: 35,
                                      width: size.width * 0.9,
                                      // padding:const EdgeInsets.all(8.0),
                                      decoration: BoxDecoration(
                                        color: ConstColors.amber,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Center(
                                        child: Text(
                                          "Cash Sale",
                                          style: TextStyle(
                                              color: Colors.black,
                                              fontWeight: FontWeight.w500,
                                              fontSize: 20,
                                              fontFamily: 'Assistant-VariableFont_wght.ttf'),
                                        ),
                                      )),
                                ),
                                //imprest
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 30,
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: _buildOutput2Column(
                                            label: 'Cash Sale')),
                                    Expanded(
                                        flex: 1,
                                        child: SizedBox()),
                                    Expanded(
                                        flex: 5,
                                        child: _pertonpercentagerow(
                                            focusnode: ImprestNode1,
                                            nextFocusNode: CashinhandNode2,
                                            label: '',
                                            controller1: Imprestcontroller,
                                            context: context,
                                            isread1: false)),
                                    SizedBox(width: 10),

                                    SizedBox(width: 20),
                                    // Expanded(
                                    //   flex: 2,
                                    //   child: SizedBox(
                                    //     // width: 200,
                                    //   ),
                                    // )
                                  ],
                                ),
                                //cash in hand
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 30,
                                    ),
                                    InkWell(
                                      onTap: () {
                                        // _showDenominationDialog();
                                      },
                                      child: Expanded(
                                          flex: 4,
                                          child: _buildOutput2Column(
                                              label: 'Cash In Hand')),
                                    ),
                                    SizedBox(width: 20,),
                                    Expanded(
                                        flex: 1,
                                        child: SizedBox()),
                                    // SizedBox(width: 15),
                                    Expanded(
                                        flex: 5,
                                        child: _pertonpercentagerow(
                                          context: context,
                                          label: '',
                                          controller1: Cashinhandcontroller,
                                          focusnode: CashinhandNode2,
                                          nextFocusNode: billNode3,
                                          isread1: true,

                                        )),
                                    SizedBox(width: 10),

                                    SizedBox(width: 20),

                                    // SizedBox(width: 50),
                                    // Expanded(
                                    //   flex: 2,
                                    //   child: SizedBox(
                                    //     // width: 200,
                                    //   ),
                                    // )
                                  ],
                                ),
                                //bill

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      width: 30,
                                    ),
                                    Expanded(
                                        flex: 4,
                                        child: _buildOutput2Column(label: 'Bill' ??
                                            descriptioncontroller.text)),
                                    // Expanded(
                                    //     flex: 1,
                                    //     child: SizedBox()),
                                    SizedBox(width: 25,),
                                    Expanded(
                                        flex: 5,
                                        child: _pertonpercentagerow(
                                            context: context,
                                            focusnode: billNode3,
                                            nextFocusNode: ShortExcessNode1,
                                            label: '',
                                            controller1: amountcontroller,
                                            isread1: false)),
                                    SizedBox(width: 30),
                                  ],
                                ),
                                SizedBox(height: 10,),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(width: 30,),
                                    Expanded(
                                        flex: 5,
                                        child: _buildOutput2Column(
                                            label: 'Short/Excess')),
                                    // Expanded(
                                    //     flex: 1,
                                    //     child: SizedBox()),
                                    SizedBox(width: 10,),
                                    Expanded(
                                      flex: 5,
                                      child:TextFormField(
                                        controller: ShortExcesscontroller,
                                        textAlign: TextAlign.center,
                                        focusNode: ShortExcessNode1,
                                        // onFieldSubmitted: (_) {
                                        //   if (nextFocusNode != null) {
                                        //     FocusScope.of(context).requestFocus(nextFocusNode);
                                        //   } else {
                                        //     FocusScope.of(context)
                                        //         .unfocus(); // Hide keyboard if no next field
                                        //   }
                                        // },
                                        keyboardType: TextInputType.phone,
                                        onChanged: (value) {
                                          // setState(() {
                                          //   // _calculateTotal(denominations[index]['denomination'], index, value);
                                          //
                                          // });
                                        },
                                        decoration: const InputDecoration(
                                          contentPadding: EdgeInsets.symmetric(vertical: 4.0),
                                          border: OutlineInputBorder(),
                                          isDense: true,
                                        ),
                                      ),),
                                    SizedBox(width: 30,),
                                  ],
                                ),
                                SizedBox(height: 10,),
                              ],
                            ),
                          ),
                        ),
                        // Center(
                        //   child: SizedBox(
                        //     height: 45,
                        //     child: ElevatedButton(
                        //       style: ElevatedButton.styleFrom(
                        //         backgroundColor: ConstColors.amber,
                        //         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        //         padding: const EdgeInsets.symmetric(horizontal: 40),
                        //       ),
                        //       onPressed: () => Navigator.pop(context),
                        //       child: const Text('Add', style: TextStyle(color: Colors.black)),
                        //     ),
                        //   ),
                        // ),
                        SizedBox(height: 30,),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

    Widget _buildOutput2Column({
      required String label,
      // required TextEditingController controller1,
      // required bool isread1,
    }) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Label Text
          SizedBox(height: 12,),
          Text(
            label,
            style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: ConstColors.black,
                fontFamily: 'Assistant'
            ),
            textAlign: TextAlign.start,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      );
    }

    Widget _pertonpercentagerow({
      required String label,
      required TextEditingController controller1,
      required bool isread1,
      TextInputType? keyboardtype,
      FocusNode? focusnode, // Fixed: lowercase type
      FocusNode? nextFocusNode, // Added to move to the next field
      required BuildContext context,
    }) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            flex: 12,
            child: Column(
              children: [
                Text(
                  label,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 5),
                  child: Container(
                    height: 30,
                    // Explicit height for consistent alignment
                    width: 200,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: TextFormField(
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                      controller: controller1,
                      readOnly: isread1,
                      maxLines: 1,
                      focusNode: focusnode,
                      textInputAction: nextFocusNode != null
                          ? TextInputAction.next
                          : TextInputAction.done,
                      keyboardType: keyboardtype ?? TextInputType.number,
                      onFieldSubmitted: (_) {
                        if (nextFocusNode != null) {
                          FocusScope.of(context).requestFocus(nextFocusNode);
                        } else {
                          FocusScope.of(context)
                              .unfocus(); // Hide keyboard if no next field
                        }
                      },
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.only(top: 14),
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.black, width: 2.0),
                        ),
                        floatingLabelBehavior: FloatingLabelBehavior.always,
                        floatingLabelAlignment: FloatingLabelAlignment.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }
}