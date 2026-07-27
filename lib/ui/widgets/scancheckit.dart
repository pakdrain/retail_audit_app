
import 'package:flutter/material.dart';
import 'package:retail_audit_app/ui/widgets/assignedassets_widget.dart';
import 'package:retail_audit_app/ui/widgets/scan_widget.dart';

import '../../constants/constants.dart';

class LogComplaint extends StatelessWidget {
  final int? customerId; // 👈 new parameter
  final String? customername;
  LogComplaint({super.key, this.customerId, this.customername});
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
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
            "Survey Form",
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
    child: Form(
    key: _formKey,
    child: Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [

            SizedBox(height: 200,),

            Row(
              children: [

                ActionButton1(
                  icon: Icons.qr_code_2_sharp,
                  label: "Scan Asset QR Code",

                  onPressed: () {
                    print("Customerchgdhj ID: $customerId");
                    AppNav.push(context, page:  QrCodeScreen());
                  },
                ),
              ],
            ),
            SizedBox(height: 12,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ActionButton1(
                  icon: Icons.message_rounded,
                  label: "Freezer Is Not Here & Bar Code",
                  onPressed: () {
                    print("id$customerId");
                    AppNav.push(
                      context,
                      page: AssignedAssetDetailScreen(
                        customerId: customerId ?? 0,
                        fromScan: true,
                        customername: customername ?? '',

                      ),
                    );
                  },
                ),

              ],
            ),
          ],
        ),

      ),
    )  );
  }));
  }}

class ActionButton1 extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const ActionButton1({
    super.key,
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 8.0),
          padding: const EdgeInsets.symmetric(vertical: 5.0),
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Padding(
            padding: const EdgeInsets.all(5.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [


                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),

                Icon(
                  icon,
                  color: Colors.green,
                  size: 40,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
