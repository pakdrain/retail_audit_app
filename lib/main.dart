import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import "package:provider/provider.dart";
import 'package:retail_audit_app/controller/DbmsControllers.dart';
import 'package:retail_audit_app/controller/DivisionController.dart';
import 'package:retail_audit_app/controller/auditorremarks.dart';
import 'package:retail_audit_app/controller/availabilty_controller.dart';
import 'package:retail_audit_app/controller/customerdetails_controller.dart';
import 'package:retail_audit_app/controller/sales_persons_controller.dart';
import 'package:retail_audit_app/controller/Ar_customer_controller.dart';
import 'package:retail_audit_app/controller/survey_controller.dart';
import 'package:retail_audit_app/services/shared_pref_service.dart';
import 'package:retail_audit_app/stock/Module/imprest/pages/imprest.dart';
import 'package:retail_audit_app/stock/repository/cashform/cashform.dart';
import 'package:retail_audit_app/stock/repository/dropdown/dropdown.dart';
import 'package:retail_audit_app/stock/repository/imprest/imprest.dart';
import 'package:retail_audit_app/ui/screens/splashscreen.dart';
import 'controller/Auditorobservationcontrollers.dart';
import 'controller/BranchController.dart';
import 'controller/CashSaleControllers.dart';
import 'controller/ImprestControllers.dart';
import 'controller/ProductControllers.dart';
import 'controller/RegionController.dart';
import 'controller/ReportHomeController.dart';
import 'controller/Stock_controller.dart';
import 'controller/StoreController.dart';
import 'controller/auditor_controller.dart';
import 'controller/login_controller.dart';
import 'controller/product_controller.dart';
import 'controller/scan_repository.dart';
import 'controller/stockdetailsItemscontroller.dart';
import 'controller/survey&availability_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppPreferences.initializeSharedPrefs();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductController()),
        ChangeNotifierProvider(create: (_) => RetailAuditController()),
        ChangeNotifierProvider(create: (_) => ArCustomersController()),
        ChangeNotifierProvider(create: (_) => SalesPersonsController()),
        ChangeNotifierProvider(create: (_) => CustomersDetailsController()),
        ChangeNotifierProvider(create: (_) => AvailabilityController()),
        ChangeNotifierProvider(create: (_) => LogInController()),
        ChangeNotifierProvider(create: (_) => BothController()),
        ChangeNotifierProvider(create: (_) => AuditorController()),
        ChangeNotifierProvider(create: (_) => ApiServiceController()),
        ChangeNotifierProvider(create: (_) => ObservationProvider()),
        ChangeNotifierProvider(create: (_) => StockRepository()),
        ChangeNotifierProvider(create: (_) => DbmsController()),
        ChangeNotifierProvider(create: (_) => ProductsController()),
        ChangeNotifierProvider(create: (_) => DivisionController()),
        ChangeNotifierProvider(create: (_) => RegionController()),
        ChangeNotifierProvider(create: (_) => BranchController()),
        ChangeNotifierProvider(create: (_) => StoreController()),
        ChangeNotifierProvider(create: (_) => CashSaleController()),
        ChangeNotifierProvider(create: (_) => Stockdetailsitemcontrollers()),
        ChangeNotifierProvider(create: (_) => ImprestControllers()),
        ChangeNotifierProvider(create: (_) => ReportHomeController()),
        ChangeNotifierProvider(create: (_) => AssetsRepository()),
        ChangeNotifierProvider(create: (_) => AuthRepository()),
        ChangeNotifierProvider(create: (_) => CashFormRepository()),
        ChangeNotifierProvider(create: (_) => ImprestFormRepository()),
  // ChangeNotifierProvider(
  // create: (_) => AuditObservationProvider()),
      ],
      child: GetMaterialApp(
        debugShowCheckedModeBanner: false,

          home:  SplashScreen()),
          //Imprestform( auditId: 521,)),
    ),
  );
}