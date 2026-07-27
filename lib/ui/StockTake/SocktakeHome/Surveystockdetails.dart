import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/BranchController.dart';
import 'package:retail_audit_app/controller/DivisionController.dart';
import 'package:retail_audit_app/controller/RegionController.dart';
import 'package:retail_audit_app/controller/StoreController.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/ui/StockTake/SocktakeHome/stocktake%20report.dart';
import '../../../constants/dropdown_values.dart';
import '../../../controller/stockdetailsItemscontroller.dart';
import '../../../controller/survey&availability_controller.dart';
import '../../../controller/survey_controller.dart';
import '../../../models/DivisionModel.dart';
import '../../../models/regionmode.dart';
import '../../widgets/reuseable_buttons.dart';
import '../../widgets/reuseable_text_field.dart';


class StockTakedetail extends StatefulWidget {
  const StockTakedetail({super.key});

  // HomeScreen({required this.surveyDetails, super.key});
  // SurveyDetails surveyDetails;
  @override
  State<StockTakedetail> createState() => _StockTakedetailState();
}

class _StockTakedetailState extends State<StockTakedetail> {

  List<DivisionModel> Divisonlist=[];
  List<BranchModel> BranchList=[];
  List<ItemFromModel> ItemList=[];
  List<DivisionModel> auditorDivisionList=[];
  List<RegionModel> RegionList=[];
  List<StoreModel> StoreList=[];
  DivisionModel? division;
 RegionModel? region;
  BranchModel? Branch;
  ItemFromModel? ItemFrom;
  ItemFromModel? Itemto;
  StoreModel? Store;
  @override
  void initState() {
    // Provider.of<AvailabilityController>(context, listen: false)
    //     .getAvailabilityDetails();
    // Provider.of<RetailAuditController>(context, listen: false)
    //     .getSurveyDetails();
    // Provider.of<BothController>(context, listen: false).getSABothData();
    // _loadRemarks();

      WidgetsBinding.instance.addPostFrameCallback((_) async {
        Divisonlist = await Provider.of<DivisionController>(context, listen: false).getAuditorDivision();
        RegionList=(await Provider.of<RegionController>(context, listen: false).getAuditorRegion());
        ItemList = await Provider.of<Stockdetailsitemcontrollers>(context, listen: false).getitemslist();
        setState(() {}); // Update the UI after fetching the data
      });


    super.initState();
  }
  @override
  // void didChangeDependencies() {
  //   // TODO: implement didChangeDependencies
  //   WidgetsBinding.instance.addPostFrameCallback((_) async {
  //     Divisonlist = await Provider.of<DivisionController>(context, listen: false).getAuditorDivision();
  //     RegionList=(await Provider.of<RegionController>(context, listen: false).getAuditorRegion());
  //     ItemList = await Provider.of<Stockdetailsitemcontrollers>(context, listen: false).getitemslist();
  //     setState(() {}); // Update the UI after fetching the data
  //   });
  //   super.didChangeDependencies();
  // }
  ConstValues constValue = ConstValues();
  String? salesOfficerVisitsValue;
  Future<String> selectDate(String dateformat) async {
    DateTime? pickedDate = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(2000),
        lastDate: DateTime(2030));
    if (pickedDate != null) {
      dateformat = DateFormat("dd-MM-yyyy").format(pickedDate);
    }
    return dateformat;
  }
  final toDateController = TextEditingController();
  final fromDateController = TextEditingController();
  final DivisiontextController = TextEditingController();
  final BranchController1 = TextEditingController();
  final Fromitemcontroller = TextEditingController();
  final toitemcontroller = TextEditingController();
  final storecontroller = TextEditingController();
  final RegionController1 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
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
            "Stock Take Form",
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
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      // mainAxisAlignment: MainAxisAlignment.center,
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(height: 80,),
                        Container(
                            height: 55,
                            width: size.width * 0.9,
                          decoration: BoxDecoration(
                            color: ConstColors.amber,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child:Center(
                            child: Text(
                              "Stock Take",
                              style: TextStyle(color: Colors.black,fontWeight: FontWeight.w500,fontSize: 22,fontFamily: ''),
                            ),
                          )

                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 35,
                          width: size.width * 0.9,
                          child:Container(
                            decoration: BoxDecoration(
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.grey.shade300,
                              //     blurRadius: 16,
                              //     offset: const Offset(
                              //         0, 2), // Shadow position
                              //   ),
                              // ],
                              color: Colors.white,
                              // border: Border.all(color: Colors.black54),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: StatefulBuilder(
                                builder: (context, builderState) {
                                  return Consumer<DivisionController>(
                                      builder: (context, selesPerson, child) {
                                        if (selesPerson.isLoading) {
                                          return const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator()),
                                          );
                                        } else {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<DivisionModel>(
                                              iconStyleData:
                                              const IconStyleData(iconSize: 30),
                                              isExpanded: true,
                                              value: division,
                                              hint: const Text(
                                                'Select Divsion',
                                                style: TextStyle(
                                                    fontFamily: 'avenirMedium.ttf'),
                                              ),
                                              onChanged: (selectedPerson) {
                                                setState(() {
                                                  division = selectedPerson;

                                                });
                                                // if (selectedPerson != null) {
                                                //   setState(() {
                                                //     division =
                                                //         selectedPerson;
                                                //     Provider.of<CustomersDetailsController>(
                                                //       context,
                                                //       listen: false,
                                                //     ).getdbmsCustomerData(
                                                //         salesPersonId:
                                                //         selectedSalesPerson!
                                                //             .salesPersonId);
                                                //   });
                                                //
                                                //   Do something with the selected sales person
                                                // }
                                              },
                                              items: Divisonlist
                                                  .map((salesPersons) =>
                                                  DropdownMenuItem<DivisionModel>(
                                                    value: salesPersons,
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical:
                                                          8.0), // Add vertical padding
                                                      child: Text(
                                                        '${salesPersons.valueSetValue ?? ''} - ${salesPersons.valueSetDescription ?? ''}',
                                                        // maxLines: 2, // Allow up to 2 lines
                                                        // overflow: TextOverflow.visible,
                                                      ),
                                                    ),
                                                  ))
                                                  .toList(),
                                              dropdownStyleData:
                                              const DropdownStyleData(
                                                maxHeight: 350,
                                              ),
                                              dropdownSearchData: DropdownSearchData(
                                                  searchController: DivisiontextController,
                                                  searchInnerWidgetHeight: 50,
                                                  searchInnerWidget: Container(
                                                    height: 60,
                                                    padding: const EdgeInsets.only(
                                                      top: 8,
                                                      bottom: 4,
                                                      right: 8,
                                                      left: 8,
                                                    ),
                                                    child: TextFormField(
                                                      expands: true,
                                                      maxLines: null,
                                                      controller: DivisiontextController,
                                                      decoration: InputDecoration(
                                                        prefixIcon:
                                                        const Icon(Icons.search),
                                                        isDense: true,
                                                        contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 8,
                                                        ),
                                                        hintStyle: const TextStyle(
                                                            fontSize: 11),
                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  searchMatchFn: (item, searchValues) {
                                                    final concatenatedValues =
                                                        '${item.value!.valueSetValue} ${item.value!.valueSetDescription}';

                                                    return concatenatedValues
                                                        .toLowerCase()
                                                        .contains(
                                                        searchValues.toLowerCase());
                                                  }),
                                              //This to clear the search value when you close the menu
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {
                                                  //textEditingController.clear();
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      });
                                }),
                          ),

                        ),
                        SizedBox(height: 10,),

                        SizedBox(
                          height: 35,
                          width: size.width * 0.9,
                          child:Container(
                            decoration: BoxDecoration(

                              color: Colors.white,
                              // border: Border.all(color: Colors.black54),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: StatefulBuilder(
                                builder: (context, builderState) {
                                  return Consumer<RegionController>(
                                      builder: (context, region1, child) {
                                        if (region1.isLoading) {
                                          return const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator()),
                                          );
                                        } else {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<RegionModel>(
                                              iconStyleData:
                                              const IconStyleData(iconSize: 30),
                                              isExpanded: true,
                                              value: region,
                                              hint: const Text(
                                                'Select Region',
                                                style: TextStyle(
                                                    fontFamily: 'avenirMedium.ttf'),
                                              ),
                                              onChanged: (selectedRegion) async {
                                                if (selectedRegion == null) return; // Prevent null region selection

                                                setState(() {
                                                  region = selectedRegion;
                                                  BranchList = []; // Clear the branch list initially while loading
                                                });

                                                // Use selectedRegion instead of region to ensure it's not null
                                                if (selectedRegion.regionId != null) {
                                                  List<BranchModel> fetchedBranches =
                                                  await Provider.of<BranchController>(context, listen: false)
                                                      .getAuditorBranch(Region: selectedRegion.regionId);

                                                  setState(() {
                                                    BranchList = fetchedBranches; // Update branch list after fetching
                                                  });
                                                }
                                              },

                                              items: RegionList
                                                  .map((salesPersons) =>
                                                  DropdownMenuItem<RegionModel>(
                                                    value: salesPersons,
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical:
                                                          8.0), // Add vertical padding
                                                      child: Text(
                                                        '${salesPersons.regionId ?? ''} - ${salesPersons.region ?? ''}',
                                                        // maxLines: 2, // Allow up to 2 lines
                                                        // overflow: TextOverflow.visible,
                                                      ),
                                                    ),
                                                  ))
                                                  .toList(),

                                              //items: RegionList.map((salesPerson) => DropdownMenuItem<RegionModel>(
                                              //   value: region, // Should be salesPerson, NOT region
                                              //   child: Padding(
                                              //     padding: const EdgeInsets.symmetric(vertical: 8.0),
                                              //     child: Text('${region!.regionId ?? ''} - ${region!.region ?? ''}'),
                                              //   ),
                                              // )).toList(),
                                              //
                                              dropdownStyleData:
                                              const DropdownStyleData(
                                                maxHeight: 350,
                                              ),
                                              dropdownSearchData: DropdownSearchData(
                                                  searchController: RegionController1,
                                                  searchInnerWidgetHeight: 50,
                                                  searchInnerWidget: Container(
                                                    height: 60,
                                                    padding: const EdgeInsets.only(
                                                      top: 8,
                                                      bottom: 4,
                                                      right: 8,
                                                      left: 8,
                                                    ),
                                                    child: TextFormField(
                                                      expands: true,
                                                      maxLines: null,
                                                      controller: RegionController1,
                                                      decoration: InputDecoration(
                                                        prefixIcon:
                                                        const Icon(Icons.search),
                                                        isDense: true,
                                                        contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 8,
                                                        ),
                                                        hintStyle: const TextStyle(
                                                            fontSize: 11),
                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  searchMatchFn: (item, searchValues) {
                                                    final concatenatedValues =
                                                        '${item.value!.regionId} ${item.value!.region}';

                                                    return concatenatedValues
                                                        .toLowerCase()
                                                        .contains(
                                                        searchValues.toLowerCase());
                                                  }),
                                              //This to clear the search value when you close the menu
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {
                                                  //textEditingController.clear();
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      });
                                }),
                          ),

                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 35,
                          width: size.width * 0.9,
                          child:Container(
                            decoration: BoxDecoration(
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.grey.shade300,
                              //     blurRadius: 16,
                              //     offset: const Offset(
                              //         0, 2), // Shadow position
                              //   ),
                              // ],
                              color: Colors.white,
                              // border: Border.all(color: Colors.black54),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: StatefulBuilder(
                                builder: (context, builderState) {
                                  return Consumer<BranchController>(
                                      builder: (context, selesPerson, child) {
                                        if (selesPerson.isLoading) {
                                          return const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator()),
                                          );
                                        } else {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<BranchModel>(
                                              iconStyleData:
                                              const IconStyleData(iconSize: 30),
                                              isExpanded: true,
                                              value: Branch,
                                              hint: const Text(
                                                'Select Branch',
                                                style: TextStyle(
                                                    fontFamily: 'avenirMedium.ttf'),
                                              ),
                                              onChanged: (selectedBranch) async {
                                                if (selectedBranch == null) return; // Prevent null region selection

                                                setState(() {
                                                  Branch = selectedBranch;
                                                  StoreList = []; // Clear the branch list initially while loading
                                                });

                                                // Use selectedRegion instead of region to ensure it's not null
                                                if (selectedBranch.branchNo != null) {
                                                  List<StoreModel> fetchedStore =
                                                  await Provider.of<StoreController>(context, listen: false)
                                                      .getAuditorStore(Branch_id: selectedBranch.branchNo);

                                                  setState(() {
                                                    StoreList = fetchedStore; // Update branch list after fetching
                                                  });
                                                }
                                              },

                                              items: BranchList
                                                  .map((salesPersons) =>
                                                  DropdownMenuItem<BranchModel>(
                                                    value: salesPersons,
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical:
                                                          8.0), // Add vertical padding
                                                      child: SizedBox(
                                                        height: 70,
                                                        child: Text(
                                                          '${salesPersons.branchNo ?? ''} - ${salesPersons.branchName ?? ''}',
                                                          style: const TextStyle(fontSize: 12), // Adjust font size if needed
                                                          maxLines: 2, // Allow wrapping
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ),
                                                  ))
                                                  .toList(),
                                              dropdownStyleData:
                                              const DropdownStyleData(
                                                maxHeight: 350,
                                              ),
                                              dropdownSearchData: DropdownSearchData(
                                                  searchController: BranchController1,
                                                  searchInnerWidgetHeight: 50,
                                                  searchInnerWidget: Container(
                                                    height: 60,
                                                    padding: const EdgeInsets.only(
                                                      top: 8,
                                                      bottom: 4,
                                                      right: 8,
                                                      left: 8,
                                                    ),
                                                    child: TextFormField(
                                                      expands: true,
                                                      maxLines: null,
                                                      controller: BranchController1,
                                                      decoration: InputDecoration(
                                                        prefixIcon:
                                                        const Icon(Icons.search),
                                                        isDense: true,
                                                        contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 8,
                                                        ),
                                                        hintStyle: const TextStyle(
                                                            fontSize: 11),
                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  searchMatchFn: (item, searchValues) {
                                                    final concatenatedValues =
                                                        '${item.value!.branchNo} ${item.value!.branchName}';

                                                    return concatenatedValues
                                                        .toLowerCase()
                                                        .contains(
                                                        searchValues.toLowerCase());
                                                  }),
                                              //This to clear the search value when you close the menu
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {
                                                  //textEditingController.clear();
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      });
                                }),
                          ),

                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 35,
                          width: size.width * 0.9,
                          child:Container(
                            decoration: BoxDecoration(
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.grey.shade300,
                              //     blurRadius: 16,
                              //     offset: const Offset(
                              //         0, 2), // Shadow position
                              //   ),
                              // ],
                              color: Colors.white,
                              // border: Border.all(color: Colors.black54),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: StatefulBuilder(
                                builder: (context, builderState) {
                                  return Consumer<StoreController>(
                                      builder: (context, selesPerson, child) {
                                        if (selesPerson.isLoading) {
                                          return const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator()),
                                          );
                                        } else {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<StoreModel>(
                                              iconStyleData:
                                              const IconStyleData(iconSize: 30),
                                              isExpanded: true,
                                              value: Store,
                                              hint: const Text(
                                                'Select Store',
                                                style: TextStyle(
                                                    fontFamily: 'avenirMedium.ttf'),
                                              ),
                                              onChanged: (selectedStore) async {
                                                if (selectedStore == null) return; // Prevent null region selection

                                                setState(() {
                                                  Store = selectedStore;
                                                  // StoreList = []; // Clear the branch list initially while loading
                                                });
                                                // if (Store.branchNo != null) {
                                                //   List<StoreModel> fetchedStore =
                                                //   await Provider.of<DivisionController>(context, listen: false)
                                                //       .getAuditorStore(Branch_id: selectedBranch.branchNo);
                                                //
                                                //   setState(() {
                                                //     StoreList = fetchedStore; // Update branch list after fetching
                                                //   });
                                                // }
                                              },
                                              // items: StoreList
                                              //     .map((salesPersons) =>
                                              //     DropdownMenuItem<StoreModel>(
                                              //       value: salesPersons,
                                              //       child: Padding(
                                              //         padding: const EdgeInsets
                                              //             .symmetric(
                                              //             vertical:
                                              //             8.0), // Add vertical padding
                                              //         child: Text(
                                              //           '${salesPersons. ?? ''} - ${salesPersons.branchName ?? ''}',
                                              //           // maxLines: 2, // Allow up to 2 lines
                                              //           // overflow: TextOverflow.visible,
                                              //         ),
                                              //       ),
                                              //     ))
                                              //     .toList(),
                                              items: StoreList
                                                  .map((salesPersons) =>
                                                  DropdownMenuItem<StoreModel>(
                                                    value: salesPersons,
                                                    child: Padding(
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          vertical:
                                                          8.0), // Add vertical padding
                                                      child: Text(
                                                        '${salesPersons.storeName ?? ''}',
                                                        // maxLines: 2, // Allow up to 2 lines
                                                        // overflow: TextOverflow.visible,
                                                      ),
                                                    ),
                                                  ))
                                                  .toList(),
                                              dropdownStyleData:
                                              const DropdownStyleData(
                                                maxHeight: 350,
                                              ),
                                              dropdownSearchData: DropdownSearchData(
                                                  searchController: storecontroller,
                                                  searchInnerWidgetHeight: 50,
                                                  searchInnerWidget: Container(
                                                    height: 60,
                                                    padding: const EdgeInsets.only(
                                                      top: 8,
                                                      bottom: 4,
                                                      right: 8,
                                                      left: 8,
                                                    ),
                                                    child: TextFormField(
                                                      expands: true,
                                                      maxLines: null,
                                                      controller: storecontroller,
                                                      decoration: InputDecoration(
                                                        prefixIcon:
                                                        const Icon(Icons.search),
                                                        isDense: true,
                                                        contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 8,
                                                        ),
                                                        hintStyle: const TextStyle(
                                                            fontSize: 11),
                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  searchMatchFn: (item, searchValues) {
                                                    final concatenatedValues =
                                                        '${item.value!.storeName}';

                                                    return concatenatedValues
                                                        .toLowerCase()
                                                        .contains(
                                                        searchValues.toLowerCase());
                                                  }),
                                              //This to clear the search value when you close the menu
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {
                                                  //textEditingController.clear();
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      });
                                }),
                          ),

                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 35,
                          width: size.width * 0.9,
                          child:Container(
                            decoration: BoxDecoration(
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.grey.shade300,
                              //     blurRadius: 16,
                              //     offset: const Offset(
                              //         0, 2), // Shadow position
                              //   ),
                              // ],
                              color: Colors.white,
                              // border: Border.all(color: Colors.black54),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: StatefulBuilder(
                                builder: (context, builderState) {
                                  return Consumer<DivisionController>(
                                      builder: (context, selesPerson, child) {
                                        if (selesPerson.isLoading) {
                                          return const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator()),
                                          );
                                        } else {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<ItemFromModel>(
                                              iconStyleData:
                                              const IconStyleData(iconSize: 30),
                                              isExpanded: true,
                                              value: ItemFrom,
                                              hint: const Text(
                                                'From Item',
                                                style: TextStyle(
                                                    fontFamily: 'avenirMedium.ttf'),
                                              ),
                                              onChanged: (selectedItem) async {
                                                if (selectedItem == null) return; // Prevent null region selection

                                                setState(() {
                                                  ItemFrom = selectedItem;
                                                 // StoreList = []; // Clear the branch list initially while loading
                                                });


                                              },

                                              items: ItemList.map(
                                                    (salesPersons) => DropdownMenuItem<ItemFromModel>(
                                                  value: salesPersons,
                                                  child: SizedBox(
                                                    height: 70, // Increase this value as needed
                                                    child: Text(
                                                      '${salesPersons.itemDesc ?? ''}',
                                                      style: const TextStyle(fontSize: 13), // Adjust font size if needed
                                                      maxLines: 2, // Allow wrapping
                                                      overflow: TextOverflow.ellipsis, // or TextOverflow.visible
                                                    ),
                                                  ),
                                                ),
                                              ).toList(),

                                              dropdownStyleData:
                                              const DropdownStyleData(
                                                maxHeight: 350,
                                              ),
                                              dropdownSearchData: DropdownSearchData(
                                                  searchController: Fromitemcontroller,
                                                  searchInnerWidgetHeight: 50,
                                                  searchInnerWidget: Container(
                                                    height: 60,
                                                    padding: const EdgeInsets.only(
                                                      top: 8,
                                                      bottom: 4,
                                                      right: 8,
                                                      left: 8,
                                                    ),
                                                    child: TextFormField(
                                                      expands: true,
                                                      maxLines: null,
                                                      controller: Fromitemcontroller,
                                                      decoration: InputDecoration(
                                                        prefixIcon:
                                                        const Icon(Icons.search),
                                                        isDense: true,
                                                        contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 8,
                                                        ),
                                                        hintStyle: const TextStyle(
                                                            fontSize: 11),
                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  searchMatchFn: (item, searchValues) {
                                                    final concatenatedValues =
                                                        '${item.value!.itemCode} ${item.value!.itemDesc}';

                                                    return concatenatedValues
                                                        .toLowerCase()
                                                        .contains(
                                                        searchValues.toLowerCase());
                                                  }),
                                              //This to clear the search value when you close the menu
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {
                                                  //textEditingController.clear();
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      });
                                }),
                          ),

                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 35,
                          width: size.width * 0.9,
                          child:Container(
                            decoration: BoxDecoration(
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Colors.grey.shade300,
                              //     blurRadius: 16,
                              //     offset: const Offset(
                              //         0, 2), // Shadow position
                              //   ),
                              // ],
                              color: Colors.white,
                              // border: Border.all(color: Colors.black54),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: StatefulBuilder(
                                builder: (context, builderState) {
                                  return Consumer<Stockdetailsitemcontrollers>(
                                      builder: (context, selesPerson, child) {
                                        if (selesPerson.isLoading) {
                                          return const Center(
                                            child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child: CircularProgressIndicator()),
                                          );
                                        } else {
                                          return DropdownButtonHideUnderline(
                                            child: DropdownButton2<ItemFromModel>(
                                              iconStyleData:
                                              const IconStyleData(iconSize: 30),
                                              isExpanded: true,
                                              value: Itemto,
                                              hint: const Text(
                                                'To Item',
                                                style: TextStyle(
                                                    fontFamily: 'avenirMedium.ttf'),
                                              ),
                                              onChanged: (selectedItem) async {
                                                if (selectedItem == null) return; // Prevent null region selection

                                                setState(() {
                                                  Itemto = selectedItem;
                                                  // StoreList = []; // Clear the branch list initially while loading
                                                });

                                                // Use selectedRegion instead of region to ensure it's not null
                                                // if (selectedItem.branchNo != null) {
                                                //   List<StoreModel> fetchedStore =
                                                //   await Provider.of<DivisionController>(context, listen: false)
                                                //       .getAuditorStore(Branch_id: selectedBranch.branchNo);
                                                //
                                                //   setState(() {
                                                //     StoreList = fetchedStore; // Update branch list after fetching
                                                //   });
                                                // }
                                              },

                                              items: ItemList.map(
                                                    (salesPersons) => DropdownMenuItem<ItemFromModel>(
                                                  value: salesPersons,
                                                  child: SizedBox(
                                                    height: 70, // Increase this value as needed
                                                    child: Text(
                                                      '${salesPersons.itemDesc ?? ''}',
                                                      style: const TextStyle(fontSize: 13), // Adjust font size if needed
                                                      maxLines: 3, // Allow wrapping
                                                      overflow: TextOverflow.ellipsis, // or TextOverflow.visible
                                                    ),
                                                  ),
                                                ),
                                              ).toList(),

                                              dropdownStyleData:
                                              const DropdownStyleData(
                                                maxHeight: 350,
                                              ),
                                              dropdownSearchData: DropdownSearchData(
                                                  searchController: toitemcontroller,
                                                  searchInnerWidgetHeight: 50,
                                                  searchInnerWidget: Container(
                                                    height: 60,
                                                    padding: const EdgeInsets.only(
                                                      top: 8,
                                                      bottom: 4,
                                                      right: 8,
                                                      left: 8,
                                                    ),
                                                    child: TextFormField(
                                                      expands: true,
                                                      maxLines: null,
                                                      controller: toitemcontroller,
                                                      decoration: InputDecoration(
                                                        prefixIcon:
                                                        const Icon(Icons.search),
                                                        isDense: true,
                                                        contentPadding:
                                                        const EdgeInsets.symmetric(
                                                          horizontal: 10,
                                                          vertical: 8,
                                                        ),
                                                        hintStyle: const TextStyle(
                                                            fontSize: 11),
                                                        border: OutlineInputBorder(
                                                          borderRadius:
                                                          BorderRadius.circular(1),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  searchMatchFn: (item, searchValues) {
                                                    final concatenatedValues =
                                                        '${item.value!.itemCode} ${item.value!.itemDesc}';

                                                    return concatenatedValues
                                                        .toLowerCase()
                                                        .contains(
                                                        searchValues.toLowerCase());
                                                  }),                                              //This to clear the search value when you close the menu
                                              onMenuStateChange: (isOpen) {
                                                if (!isOpen) {
                                                  //textEditingController.clear();
                                                }
                                              },
                                            ),
                                          );
                                        }
                                      });
                                }),
                          ),

                        ),
                        // SizedBox(
                        //   height: 35,
                        //   width: size.width * 0.9,
                        //   child: ReusableDropDownField(
                        //     dropDownValue: salesOfficerVisitsValue,
                        //     dropDownList:
                        //     constValue.salesOfficerVisits,
                        //     label: "To Item Code",
                        //     onChange: (newvalue) {
                        //       salesOfficerVisitsValue = newvalue!;
                        //       setState(
                        //               () {}); // Update the state when the value changes
                        //     },
                        //   ),
                        // ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 34,
                          width: MediaQuery.of(context).size.width * 0.9,
                          child: ReusableTextField(
                            readonly: true,
                            hintText: "Start Date",
                            radiusValue: 4,
                            controllerField: toDateController,
                            sufixicon: IconButton(
                              onPressed: () async {
                                toDateController.text =
                                await selectDate(toDateController.text);
                              },
                              icon: const Icon(Icons.date_range),
                            ),
                          ),
                        ),
                        SizedBox(height: 10,),
                        SizedBox(
                          height: 34,
                          width: MediaQuery.of(context).size.width * 0.9,
                          child: ReusableTextField(
                            readonly: true,
                            hintText: "End Date",
                            radiusValue: 4,
                            controllerField: fromDateController,
                            sufixicon: IconButton(
                              onPressed: () async {
                                fromDateController.text =
                                await selectDate(fromDateController.text);
                              },
                              icon: const Icon(Icons.date_range),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              SizedBox(
                                height: 40,
                                width: 120,
                                child: Consumer<RetailAuditController>(
                                    builder: (context, rac, c) {
                                      return rac.isLoading
                                          ? const Center(
                                        child: SizedBox(
                                            height: 30,
                                            width: 30,
                                            child: CircularProgressIndicator()),
                                      )
                                          : ReusableButtons(
                                        onPressed: () async {
                                          Navigator.push(context, MaterialPageRoute(builder: (context) => ProductTableScreen(store_id: Store?.storeId.toString(),item_code1:ItemFrom?.itemCode.toString(),item_code_2: Itemto?.itemCode.toString(),sdate: convertToCustomFormat(toDateController.text.toString()),edate: convertToCustomFormat(fromDateController.text.toString()),branch_id: Branch?.branchNo.toString(),BranchName: Branch?.branchName.toString(),)));
                                          // Navigator.push(context, MaterialPageRoute(builder: (context) => ReportHomeScreen(),));
                                        },
                                        icon: const Icon(Icons.save,
                                            color: ConstColors.black),
                                        name: "Submit",
                                        colors: ConstColors.orange,
                                      );
                                    }),
                              ),
                              SizedBox(
                                height: 40,
                                width: 120,
                                child: ReusableButtons(
                                  onPressed: () {
                                    // Navigator.push(context,
                                    //     MaterialPageRoute(builder: (_) {
                                    //       return const BootomNavigation();
                                    //     }));
                                    // _formKey.currentState?.reset();
                                    // Navigator.pop(context);
                                    setState(() {});
                                  },
                                  icon: const Icon(
                                    Icons.cancel_rounded,
                                    color: ConstColors.black,
                                  ),
                                  name: "Cancel",
                                  colors: ConstColors.orange,
                                ),
                              ),

                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ));
          },
        ));
  }
  String convertToCustomFormat(String rawDate) {
    try {
      DateTime parsed = DateFormat('dd-MM-yyyy').parse(rawDate); // adjust this format based on your input
      return DateFormat('dd-MMM-yyyy').format(parsed); // 12-Apr-2024
    } catch (e) {
      return 'Invalid date';
    }
  }
}
