import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/ui/screens/stock%20Images.dart';

import 'package:retail_audit_app/ui/widgets/paginated_listview_widget.dart';



import '../../controller/Stock_controller.dart';
import '../../controller/survey_controller.dart';
import '../../models/Stock_Models.dart';
import 'availability_images_screen.dart';
import 'edit_availability_screen.dart';

class StockDetail extends StatefulWidget {
  StockDetail({required this.availability, super.key});
  Stock availability;

  @override
  State<StockDetail> createState() => _StockDetailState();
}

class _StockDetailState extends State<StockDetail> {
  @override
  void initState() {
    super.initState();
    Stock_id = widget.availability.stockId;
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    // Provider.of<StockRepository>(context, listen: false)
    //     .getStockDetData(stockId: widget.availability.stockId );
  }
  int? Stock_id;
  @override
  Widget build(BuildContext context) {
    String extractDate(String dateTimeString) {
      // Parse the date-time string
      DateTime dateTime = DateTime.parse(dateTimeString);

      // Format the date part only
      String formattedDate =
          "${dateTime.day}-${dateTime.month}-${dateTime.year}";

      return formattedDate;
    }


    final data = widget.availability;
    final PagingController<int, Items> _pagingController =
    PagingController(firstPageKey: 0);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 40,
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, icon: Icon(Icons.arrow_back_ios_new_outlined ,size: 15,)),
        automaticallyImplyLeading: false,
        backgroundColor: ConstColors.greenColor,
        elevation: 0.0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          data.Customer.toString(),
          style: const TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf',fontSize: 16),
        ),
      ),
      body: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            return
              Container(
                height: constraints.maxHeight,
                width: constraints.maxWidth,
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
                  padding: const EdgeInsets.all(10.0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                              height: MediaQuery.of(context).size.height * 0.4,
                              child: PaginatedListView<Items>(
                                pagingController: _pagingController,
                                fetchData: (offset) async {
                                  try {
                                    // Fetch items directly from the repository
                                    final items = await context.read<StockRepository>().getStockDetData(stockId: Stock_id);
                                    print("stk id: ${data.stockId}");
                                    // Return the list of Items
                                    return items.cast<Items>();
                                  } catch (e) {
                                    print('Error fetching data: $e');
                                    return [];
                                  }
                                },
                                noMoreItemBuilder: (context, status, index) {
                                  return const SizedBox(height: 4);
                                },
                                itemBuilder: (context, item, index) {
                                  return Card(
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12.0),
                                    ),
                                    color: ConstColors.white,
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          myText('item Name:', item.title  != null ? item.title.toString() : 'N'),
                                          myText('Stock in hand:', item.total_stock  != null ? item.total_stock.toString() : 'N'),
                                          myText('Expired Stock:', item.expired_stock  != null ? item.expired_stock.toString() : 'N'),
                                          myText('Damaged Stock:', item.damaged_stock  != null ? item.damaged_stock.toString() : 'N'),

                                        ],
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                        ),

                        Card(
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            color: ConstColors.white,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent),
                              child: ExpansionTile(

                                iconColor: Colors.black,
                                collapsedIconColor: Colors.black,
                                title: const Text("Others Information",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf',
                                        color: ConstColors.black)),
                                children: [

                                  myText('Created Date:', data.createdDate != null ? data.createdDate.toString() : 'N'),
                                  myText('Total Stock In Hand:', data.totalstock != null ? data.totalstock.toString() : 'N'),
                                  myText('Total Expire Stock:', data.expiredstock != null ? data.expiredstock.toString() : 'N'),
                                  myText('Total Damage Stock:', data.damagedstock != null ? data.damagedstock.toString() : 'N'),

                                ],
                              ),
                            )),
                        const SizedBox(height: 10),
                        Card(
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(12)),
                            ),
                            color: ConstColors.white,
                            child: Theme(
                              data: Theme.of(context).copyWith(
                                  dividerColor: Colors.transparent),
                              child: ExpansionTile(
                                iconColor: Colors.black,
                                collapsedIconColor: Colors.black,
                                title: const Text("Remarks",
                                    style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf',
                                        color: ConstColors.black)),
                                children: [
                                  myText('Customers Remarks:',data.custRemarks != null ? data.custRemarks.toString() : 'No'),
                                  myText('Auditor Remarks:',data.AuditorRemarks != null ? data.AuditorRemarks.toString() : 'No'),

                                ],
                              ),
                            )),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 50,
                          child: ElevatedButton(

                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all<Color>(
                                      ConstColors.white),
                                  shape: MaterialStateProperty.all<
                                      RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                        //ide: BorderSide(color: Colors.red)
                                      )
                                  )
                              ),
                              // style: ElevatedButton.styleFrom(
                              //   backgroundColor: ConstColors.greenColor, // Background color
                              // ),
                              onPressed: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) {
                                  return StockImagesScreen(
                                    StockImages: widget.availability,
                                    StockReportId: data.stockId,
                                  );
                                }));
                              },
                              child: SizedBox(
                                width: MediaQuery
                                    .of(context)
                                    .size
                                    .width * 0.81,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("See images", style: TextStyle(
                                        fontSize: 16,fontFamily: 'avenirMedium.ttf', color: ConstColors.black),),
                                    SizedBox(
                                      height: 40,
                                      width: 40,
                                      child: Image.asset(
                                        "assets/images/imageicon.png",
                                      ),
                                    ),
                                  ],
                                ),
                              )),
                        ),
                        // SizedBox( height:15),
                        Padding(
                          padding: const EdgeInsets.all(15.0),
                          child: SizedBox(
                            width: MediaQuery
                                .of(context)
                                .size
                                .width * 0.9,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  height: 50,
                                  child: ElevatedButton(
                                      style: ButtonStyle(
                                          backgroundColor: MaterialStateProperty
                                              .all<Color>(ConstColors.orange),
                                          shape: MaterialStateProperty.all<
                                              RoundedRectangleBorder>(
                                              RoundedRectangleBorder(
                                                  borderRadius: BorderRadius
                                                      .circular(12),
                                                  side: BorderSide(color: Colors.white,width: 5)
                                              )
                                          )
                                      ),
                                      // style: ElevatedButton.styleFrom(
                                      //   backgroundColor: ConstColors.greenColor, // Background color
                                      // ),
                                      onPressed: () {
                                        // Navigator.push(context,
                                        //     MaterialPageRoute(builder: (_) {
                                        //       return EditAvailability(
                                        //         availabilityData: data.stockId,
                                        //       );
                                        //     }));
                                      },
                                      child: Center(
                                        child: Text("Edit", style: TextStyle(
                                            fontSize: 16,fontWeight: FontWeight.w600, fontFamily: 'avenirMedium.ttf', color: ConstColors.black),),
                                      )),
                                ),
                                SizedBox(
                                    height: 15),
                                Consumer<StockRepository>(
                                    builder: (context, rac, c) {
                                      return rac.isLoading
                                          ? const Center(
                                        child: SizedBox(
                                            height: 30,
                                            width: 30,
                                            child: CircularProgressIndicator()),
                                      )
                                          : SizedBox(
                                        height: 50,
                                        //  width: 120,
                                        child: ElevatedButton(
                                            style: ButtonStyle(
                                                backgroundColor: MaterialStateProperty
                                                    .all<Color>(ConstColors.orange),
                                                shape: MaterialStateProperty.all<
                                                    RoundedRectangleBorder>(
                                                    RoundedRectangleBorder(
                                                        borderRadius: BorderRadius
                                                            .circular(12),
                                                        side: BorderSide(color: Colors.white,width: 5)
                                                    )
                                                )
                                            ),
                                            onPressed: () {
                                              rac.deleteStockdetData(
                                                  context, widget.availability.stockId);
                                              rac.deleteStockMastData(
                                                  context, widget.availability.stockId);
                                              rac.deleteStockImagesData(
                                                  context, widget.availability.stockId);
                                            },
                                            child: Center(
                                              child: Text("Delete", style: TextStyle(
                                                  fontSize: 16,fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: ConstColors
                                                  .black),),
                                            )
                                        ),
                                      );
                                    }),


                              ],
                            ),
                          ),
                        ),


                      ],
                    ),
                  ),
                ),
              );

          }
      ),
      // floatingActionButton: buildFloatingActionButton(),
      // floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget myText(String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
                fontSize: 14, fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: Colors.black),
          ),
          SizedBox(
            width: MediaQuery.of(context).size.width * 0.39,
            child: Text(
              description,
              maxLines: 3,
              textAlign: TextAlign.end,
              style: const TextStyle(
                  fontSize: 14, fontWeight: FontWeight.w600,fontFamily: 'avenirMedium.ttf', color: ConstColors.greyColor),
            ),
          ),
        ],
      ),
    );
  }
}