import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/constants/constants.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';

import 'package:retail_audit_app/ui/screens/add_Dbms_Report.dart';

import '../screens/DbmsForm.dart';
import '../screens/addspecialsurvey_screen.dart';
import '../screens/addsurey_screen.dart';
import '../screens/audit_reports_screen.dart';
import '../screens/addavailibility_screen.dart';
import '../screens/home_screen.dart';

class BootomNavigation extends StatefulWidget {
  const BootomNavigation({super.key});

  @override
  _BootomNavigationState createState() => _BootomNavigationState();
}

late PageController pageController;

class _BootomNavigationState extends State<BootomNavigation> {
  int currentIndex = 0;
  @override
  void initState() {
    Provider.of<AvailabilityController>(context, listen: false)
        .getCurrentLocation();
    super.initState();
    pageController = PageController();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: PageView(
        physics: const NeverScrollableScrollPhysics(),
        controller: pageController,
        onPageChanged: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        children: [
          HomeScreen(),

          SurveyForm(),

           SpecialSurveyForm(),

          DBMSForm(),
          const AvailibilityAudit(),
        ],
      ),
      bottomNavigationBar: Container(
        color: Colors.white,
        height: 50,
        child: CurvedNavigationBar(
          height: 50,
          items: [
            const Icon(Icons.home, size: 30, color: ConstColors.white),

            const Icon(Icons.add, size: 30, color: ConstColors.white),

            const Icon(Icons.folder_special,
                size: 30, color: ConstColors.white),
            const Icon(Icons.storage,
                size: 30, color: ConstColors.white),
            const Icon(Icons.event_available,
                size: 30, color: ConstColors.white),
            // Image.asset(
            //   "assets/images/report1.png",
            //   width: 30,
            //   height: 30,
            //   color: Colors.white,
            // ),
          ],
          color: ConstColors.blueColor,
          buttonBackgroundColor: Colors.orange.shade600,
          backgroundColor: ConstColors.blueColor,
          animationDuration: const Duration(milliseconds: 500),
          onTap: (index) {
            setState(() {
              pageController.jumpToPage(index);
            });
          },
          letIndexChange: (index) => true,
        ),
      ),
    );
  }
}
