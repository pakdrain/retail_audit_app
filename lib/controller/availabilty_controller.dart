import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import '../models/availability_model.dart';
import '../models/images_model.dart';
import '../services/shared_pref_service.dart';
import '../ui/widgets/navigation_bar.dart';

class AvailabilityController extends ChangeNotifier {
  String? userId = AppPreferences.getString(AppPreferences.userID);
  List<CloseCustomer> availabilityList = [];
  List<AvailabilityImages> imagesDataList = [];
  List<AvailabilityDetail> availabilityDataList = [];
  bool isLoading = false;
  String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';
  int? closeId;
  setLoader(bool value) {
    isLoading = value;
//    notifyListeners();
  }

  Future<int?> postAvailabilityData(
      Map<String, dynamic> body, BuildContext context) async {
    try {
      setLoader(true);
      final response = await http.post(
        Uri.parse('$baseUrl/flutter-retail-audit/availability-audit'),
        body: jsonEncode(body),
        headers: {
          'Content-Type': 'application/json',
          // add any additional headers hereramzan
        },
      );
      print('Availability response: ${response.body}');
      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);
        closeId = decodedJson['close_id'];
        return closeId;
      } else {
        debugPrint(
            'Close Id not received. Status code: ${response.statusCode}');
      }
    } catch (error) {
      Fluttertoast.showToast(msg: 'Error: $error');
      print('Error: $error');
    } finally {
      setLoader(false);
    }

    return null;
  }

  Future<List<CloseCustomer>> getAvailabilityData(
      {Map<String, dynamic>? queryParams}) async {
    try {
      setLoader(true);
      final endpoint = '$baseUrl/flutter-retail-audit/availability-audit?';
      final response = await http.get(
        Uri.parse(endpoint).replace(queryParameters: queryParams),
      );
      final decodedJson = jsonDecode(response.body);
      // ignore: avoid_print
      print('availability response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        availabilityList.clear();
        availabilityList =
            dynamicItemList.map((e) => CloseCustomer.fromJson(e)).toList();
        notifyListeners();

        print('availability data: ${availabilityList.length}');
        return availabilityList;
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    setLoader(false);
    notifyListeners();
    return availabilityList;
  }

  Future<void> editAvailabilityForm(
      Map<String, dynamic> body, BuildContext context, int? closeId) async {
    try {
      setLoader(true);
      final response = await http.put(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/availability-audit?close_id=$closeId'),
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json'},
      );
      print('put response: ${response.body}');

      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        Fluttertoast.showToast(msg: "Data updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Data update failed with status code");
      }
    } catch (e, stackTrace) {
      print(
          'Exception: $e\n$stackTrace'); // Print the actual exception message and stack trace
      throw Exception(
          e.toString()); // Throw a string representation of the exception
    } finally {
      setLoader(false);
    }
  }

  /// Get Location
  Future<LatLng?> getCurrentLocation() async {
    try {
      setLoader(true);
      final bool isLocationServiceEnabled =
          await Geolocator.isLocationServiceEnabled();
      if (isLocationServiceEnabled) {
        final LocationPermission permission =
            await Geolocator.checkPermission();
        if (permission == LocationPermission.denied) {
          await Geolocator.requestPermission();
        }
        if (permission == LocationPermission.whileInUse) {
          Position position = await Geolocator.getCurrentPosition(
              desiredAccuracy: LocationAccuracy.best);

          return LatLng(position.latitude, position.longitude);
        }
      }
    } catch (e) {
      debugPrint("$e");
    } finally {
      setLoader(false);
      notifyListeners();
    }
    return null;
  }

  Future<dynamic> deleteAvailabilityData(
      BuildContext context, int? closeId) async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.delete(
        Uri.parse(
            '$baseUrl/flutter-retail-audit/availability-audit?close_id=$closeId'),
      );
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));

        Fluttertoast.showToast(msg: "Delete Successfully");
        // return surveryDataList;
      } else {
        Fluttertoast.showToast(msg: "Not Delete");
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    //return surveryDataList;
  }

  Future<void> postAvailabilityImagesData(
      Map<String, dynamic> body, BuildContext context) async {
    try {
      setLoader(true);
      notifyListeners(); // Assuming this function is correctly defined elsewhere in your code

      final response = await http.post(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/availability_images'),
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json'},
      );

      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        Fluttertoast.showToast(msg: "images created successfully!");
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        print('Images submitted successfully');
        // Successful response, handle the data here
      } else {
        // Handle error
        print('Images not submitted. Status Code: ${response.statusCode}');
        // print('Error: ${response.reasonPhrase}');
      }
    } catch (error) {
      // Handle network or other errors
      print('Error: $error');
    } finally {
      setLoader(false);
      notifyListeners();
    }
  }

  Future<AvailabilityImages> getAvailabilityImages({int? closeId}) async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.get(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/availability_images?close_id=$closeId'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('images response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        imagesDataList.clear();
        imagesDataList =
            dynamicItemList.map((e) => AvailabilityImages.fromJson(e)).toList();
        notifyListeners();

        print('retail_id: ${imagesDataList.first.closeId}');
        return imagesDataList[0];
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    return imagesDataList[0];
  }

  Future<dynamic> deleteAvailabilityImagesData(
      BuildContext context, int? closeId) async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.delete(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/availability_images?close_id=$closeId'),
      );
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        Fluttertoast.showToast(msg: "Delete Successfully");
        // return surveryDataList;
      } else {
        Fluttertoast.showToast(msg: "Not Delete");
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    //return surveryDataList;
  }

  // Future<List<AvailabilityDetail>> getAvailabilityDetails() async {
  //   try {
  //     setLoader(false);
  //     final response = await http.get(
  //         Uri.parse('http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/Availability_details'));
  //     final decodedJson = jsonDecode(response.body);
  //
  //     // ignore: avoid_print
  //     print('Availability response: ${response.body}');
  //     if (response.statusCode == 200) {
  //       List<dynamic> dynamicItemList = decodedJson['items'];
  //        availabilityDList.clear();
  //       availabilityDList =
  //           dynamicItemList.map((e) => AvailabilityDetail.fromJson(e)).toList();
  //      notifyListeners();
  //       print('Availability details: ${availabilityDList.first.customer}');
  //       return availabilityDList;
  //     }
  //   } catch (e) {
  //
  //     print('Exception: $e'); // Print the actual exception message
  //   } finally {
  //     setLoader(false);
  //   }
  //   setLoader(false);
  //   return availabilityDList;
  // }

  Future<List<AvailabilityDetail>> getAvailabilityDetails() async {
    try {
      setLoader(true);
      notifyListeners();
      final response = await http.get(Uri.parse(
          'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/Availability_details?auditor_id=$userId'));
      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('Availability response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        availabilityDataList.clear();
        availabilityDataList =
            dynamicItemList.map((e) => AvailabilityDetail.fromJson(e)).toList();
        notifyListeners();

        print('Availability details: ${availabilityDataList.first.customer}');
        return availabilityDataList;
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
      notifyListeners();
    }

    setLoader(false);
    notifyListeners();
    return availabilityDataList;
  }
}
