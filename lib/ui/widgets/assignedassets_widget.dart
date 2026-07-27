import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_switch/flutter_advanced_switch.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:provider/provider.dart';
import 'package:retail_audit_app/ui/widgets/scan_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../constants/constants.dart';
import '../../constants/dropdown_values.dart';
import '../../controller/auditorremarks.dart';
import '../../controller/customerdetails_controller.dart';
import '../../controller/scan_repository.dart';
import '../../models/auditoremarks.dart';
import '../../models/scan_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:multi_select_flutter/chip_display/multi_select_chip_display.dart';
import '../../services/shared_pref_service.dart';
import 'Reuseabledropdown.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';


class AssignedAssetDetailScreen extends StatefulWidget {
   AssignedAssetDetailScreen({
    super.key,
    this.assignedAsset,
    this.fromScan = false, this.customerId, this.customername,

  });

  final AssignedAsset? assignedAsset;
  final bool fromScan;
  final int? customerId;
  final String? customername;

  @override
  State<AssignedAssetDetailScreen> createState() =>
      _AssignedAssetDetailScreenState();
}

class _AssignedAssetDetailScreenState extends State<AssignedAssetDetailScreen> {
  final ValueNotifier<bool> _switchController = ValueNotifier(false);

  String? fBadConditionValue;
  List<String> formattedRemarks = [];
  List<String> selectedRemarks = [];
  String concatenatedRemarks = '';

  List<Remarks> auditorRemarksList = [];
  String additionalconcatenatedRemarks = '';
  ConstValues constValue = ConstValues();

  final ApiServiceController1 apiService = ApiServiceController1();



  final ImagePicker _picker = ImagePicker();

  /// ✅ list to hold selected images
  List<File> _selectedImages = [];

  /// ✅ list to hold base64 images
  List<String> _base64Images = [];
  int get finalCustomerId {
    // Convert to String first, then safely parse
    final String? customerIdFromAssetStr = widget.assignedAsset?.customerId?.toString();
    final String? customerIdFromWidgetStr = widget.customerId?.toString();

    // Safe parsing (returns null if invalid or "null")
    final int? customerIdFromAsset = int.tryParse(customerIdFromAssetStr ?? '');
    final int? customerIdFromWidget = int.tryParse(customerIdFromWidgetStr ?? '');

    // Fallback logic
    if (customerIdFromAsset == null || customerIdFromAsset == 0) {
      return customerIdFromWidget ?? 0;
    }
    return customerIdFromAsset;
  }

  String get finalCustomerName {
    // ✅ Get from asset
    final String? nameFromAsset = widget.assignedAsset?.customerName;
    // ✅ Get from widget (in case you passed it separately as String)
    final String? nameFromWidget = widget.customername?.toString(); // if widget.customerId is int

    if (nameFromAsset == null || nameFromAsset.isEmpty) {
      return nameFromWidget ?? '';
    }
    return nameFromAsset;
  }
  String? customerStatusValue2;

  bool isLoading = true;
  Future<void> loadCustomerbehiourStatus() async {
    final repo = CustomersDetailsController();
    try {
      final result = await repo.fetchfreezerremarksStatus();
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
    super.initState();
  //  _loadRemarks();
    _loadSwitchValue();
    loadCustomerbehiourStatus();

  }


  /// ✅ pick image from gallery or camera
  Future<void> _pickImage(ImageSource source) async {
    try {
      final pickedFile =
      await _picker.pickImage(source: source, imageQuality: 70);

      if (pickedFile != null) {
        final file = File(pickedFile.path);
        final bytes = await file.readAsBytes();
        final base64String = base64Encode(bytes);

        setState(() {
          _selectedImages.add(file);
          _base64Images.add(base64String);
        });

        debugPrint("📸 Picked image base64 length: ${base64String.length}");
      }
    } catch (e) {
      debugPrint("Image pick error: $e");
    }
  }

  /// ✅ remove image at index
  void _removeImage(int index) {
    setState(() {
      _selectedImages.removeAt(index);
      _base64Images.removeAt(index);
    });
  }

  Future<void> _loadSwitchValue() async {
    final prefs = await SharedPreferences.getInstance();
    final savedValue = prefs.getBool('switchValue') ?? false;
    _switchController.value = savedValue;
  }

  Future<void> _saveSwitchValue(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('switchValue', value);
  }

  // Future<void> _loadRemarks() async {
  //   List<Remarks> remarks = await apiService.getAuditorRemarksData1();
  //   setState(() {
  //     auditorRemarksList = remarks;
  //     formattedRemarks = auditorRemarksList
  //         .asMap()
  //         .entries
  //         .map((entry) => '${entry.key + 1}. ${entry.value.remarks}')
  //         .toList();
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar:   AppBar(
          elevation: 0,
          backgroundColor: ConstColors.greenColor,
          iconTheme: const IconThemeData(color: ConstColors.white),
          centerTitle: true,
          title: Text(
            "Details",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16.0,
            ),
          ),
        ),
      body:Container(
        child: Padding(
          padding: const EdgeInsets.only(left: 10,right: 10,top: 40),
          child: Card(
            elevation: 5.0,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.0),
            ),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(6.0),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      _buildRow(
                          'Asset Type:', '${widget.assignedAsset?.assetType}'),
                      _buildRow(
                          'Freezer Number:', '${widget.assignedAsset?.assetNo??0}'),
                      _buildRow('QR Code:', '${widget.assignedAsset?.assetQr}'),
                      _buildRow('Sale Officer:',
                          '${widget.assignedAsset?.salePersonName}'),
                      _buildRow('Customer ID:', '$finalCustomerId'),
                      _buildRow('Customer Name:',
                          '$finalCustomerName'),
                      _buildRow(
                        'Last Location:',
                        '${widget.assignedAsset?.lat1} , ${widget.assignedAsset?.lon1}',
                        overflow: TextOverflow.ellipsis,
                      ),


                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          ElevatedButton.icon(
                            onPressed: () => _pickImage(ImageSource.camera),
                            icon: Icon(Icons.camera_alt),
                            label: Text("Capture"),
                          ),
                          ElevatedButton.icon(
                            onPressed: () => _pickImage(ImageSource.gallery),
                            icon: Icon(Icons.photo),
                            label: Text("Gallery"),
                          ),
                        ],
                      ),

                      SizedBox(height: 20),

                      /// 🖼 Display Selected Images
                      _selectedImages.isEmpty
                          ? Text("No images selected")
                          : Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: List.generate(
                          _selectedImages.length,
                              (index) => Stack(
                            alignment: Alignment.topRight,
                            children: [
                              Image.file(
                                _selectedImages[index],
                                width: 100,
                                height: 100,
                                fit: BoxFit.cover,
                              ),
                              GestureDetector(
                                onTap: () => _removeImage(index),
                                child: CircleAvatar(
                                  radius: 12,
                                  backgroundColor: Colors.red,
                                  child: Icon(Icons.close, size: 14, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        child: Text(
                          'Remarks:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16.0,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 2),
                        child: Text(
                          widget.assignedAsset?.remarks ?? '',
                          style: const TextStyle(fontSize: 16.0),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                //       Padding(
                //         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                //         child: TextField(
                //           controller: _remarksController,
                //           decoration: const InputDecoration(
                //             labelText: "Remarks",
                //             border: OutlineInputBorder(),
                //           ),
                //           maxLines: 2,
                //         ),
                //       ),
                //       if (widget.fromScan)
                //
                //
                // const SizedBox(height: 10),


                      Container(
                        width: size.width * 0.3,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              AdvancedSwitch(
                                controller: _switchController,
                                activeColor: ConstColors.yellowColor,
                                inactiveColor: Colors.white,
                                borderRadius: const BorderRadius.all(Radius.circular(15)),
                                width: 40.0,
                                height: 20.0,
                                onChanged: (value) {
                                  _saveSwitchValue(value);
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                 Column(
                            children: [
                              SizedBox(
                                width: size.width * 0.9,
                                child: MultiSelectDialogField(
                                  items: formattedRemarks
                                      .map((remark) => MultiSelectItem<String>(remark, remark))
                                      .toList(),
                                  title: const Text("Auditor Remarks"),
                                  selectedColor: Colors.blueAccent,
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
                                      print("this is a string to be pass $concatenatedRemarks");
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
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 90,
                                width: size.width * 0.84,
                                child: ReusableDropDownField(
                                  dropDownValue: fBadConditionValue,
                                  dropDownList: constValue.fBadCondition,
                                  label: "Bad Condition No.",
                                  onChange: (newValue) {
                                    setState(() {
                                      fBadConditionValue = newValue;
                                    });
                                  },
                                ),
                              ),
                            ],
                          ),
                      Center(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 50),
                            child: Column(
                              children: [
                                Consumer<AssetsRepository>(
                                    builder: (context, assetProvider, chidl) {
                                      return assetProvider.isLoading
                                          ? const Center(
                                        child: CircularProgressIndicator(),
                                      )
                                          : GestureDetector(
                                      onTap: () async {
  try {
    final position = await _getCurrentLocation();
    final currentDate = DateTime.now().toIso8601String().split("T")[0];
    String? userId = AppPreferences.getString(AppPreferences.userID);
    final freezerQr = widget.assignedAsset?.assetQr ?? "";
    final isOn = _switchController.value;

    final String auditFinding = isOn ? "Y" : "N";
      final String remarksToSend = concatenatedRemarks.toString();
    final int badConditionToSend =
        isOn && fBadConditionValue != null && fBadConditionValue!.isNotEmpty
            ? int.parse(fBadConditionValue.toString())
            : 0;

    /// 1. Always call scanfreezer
    await Provider.of<AssetsRepository>(context, listen: false).scanfreezer(
      customerId: finalCustomerId,
      assetQr: freezerQr.toString(),
      auditLat: position.latitude.toString(),
      auditLon: position.longitude.toString(),
      auditBy: userId.toString(),
      remarks: remarksToSend,
      image1:  _base64Images.isNotEmpty ? _base64Images[0] : null,
      image2: _base64Images.length > 1 ? _base64Images[1] : null,
      image3:_base64Images.length > 2 ? _base64Images[2] : null,
      image4: _base64Images.length > 3 ? _base64Images[3] : null,
    );

    /// 2. Call scanAsset with conditional fields
    await Provider.of<AssetsRepository>(context, listen: false).scanAsset(
      customerId: finalCustomerId,
      assetQr: freezerQr.toString(),
      auditLat: position.latitude.toString(),
      auditLon: position.longitude.toString(),
      auditBy: userId.toString(),
      // ✅ Only send remarks/images when switch is ON
      remarks: isOn ? remarksToSend : null,
      image1: isOn && _base64Images.isNotEmpty ? _base64Images[0] : null,
      image2: isOn && _base64Images.length > 1 ? _base64Images[1] : null,
      image3: isOn && _base64Images.length > 2 ? _base64Images[2] : null,
      image4: isOn && _base64Images.length > 3 ? _base64Images[3] : null,
    );

    debugPrint("✔ Audit submitted with finding: $auditFinding");
  } catch (e) {
    debugPrint("Location/API Error: $e");
  }
},
                                        child: Text(
                                          "Update",
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.0,
                                          ),
                                        ),
                                      );
                                    }),
                                const SizedBox(height: 20),
                                GestureDetector(
                                  onTap: () {
                                    AppNav.push(context,
                                        page: const QrCodeScreen());
                                  },
                                  child: Text(
                                    "Re-Scan ?",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.pop(context);
                                    Navigator.pop(context);
                                  },
                                  child: Text(
                                    "Exit",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )

                      // _buildRow('Asset Type:', '${widget.frozen.assetType}'),
                    ],
                  )

              ),
           ),
          ),
        ),
      ),
    );
  }
  Widget _buildRow(String label, String value,
      {int maxLines = 1,
        TextOverflow overflow = TextOverflow.clip}) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
              child: Text(
                label,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13.0,
                ),
              ),
            ),
            Padding(
              padding:  EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.47,
                child: Text(
                  value,
                  textAlign: TextAlign.start,
                  style: const TextStyle(
                    fontSize: 13.0,
                  ),
                  // maxLines: maxLines,
                  overflow: overflow,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20.0),
      ],
    );
  }
}

Future<Position> _getCurrentLocation() async {
  bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
  if (!serviceEnabled) {
    await Geolocator.openLocationSettings();
    throw Exception("Location services are disabled.");
  }
  LocationPermission permission = await Geolocator.checkPermission();
  if (permission == LocationPermission.denied) {
    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) {
      throw Exception("Location permission denied.");
    }
  }
  if (permission == LocationPermission.deniedForever) {
    throw Exception("Location permission permanently denied.");
  }
  return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high);
}
