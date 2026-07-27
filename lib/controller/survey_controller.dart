import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:http/http.dart' as http;
import 'package:retail_audit_app/models/images_model.dart';
import 'package:geolocator/geolocator.dart';
import 'package:retail_audit_app/models/survey_models.dart';
import 'package:retail_audit_app/ui/screens/add_stocktake_screen.dart';

import '../services/shared_pref_service.dart';
import '../ui/widgets/navigation_bar.dart';

class RetailAuditController extends ChangeNotifier {
  String? userId = AppPreferences.getString(AppPreferences.userID);
  List<SurveyData> surveryDataList = [];
  List<SurveyData> surpriseDataList = [];
  List<Imagesdata> imagesDataList = [];
  List<SurveyDetails> surveyDetailList = [];

  List<int> deletedImagesList = []; // List to store deleted image indices

// Update image data in the list
  void updateImageData(int index, dynamic imagePath) {
    if (index >= 0 && index < imagesDataList.length) {
      imagesDataList[index] = imagePath; // Update the image path
      notifyListeners(); // Notify listeners to update the UI
    }
  }

  void deleteImageData(int index) {
    if (index >= 0 && index < imagesDataList.length) {
      if (!deletedImagesList.contains(index)) {
        // Mark the image as deleted by adding it to the deleted list
        deletedImagesList.add(index);
        notifyListeners(); // Notify listeners to update the UI
        print('Image at index $index has been successfully deleted.');
      } else {
        // The image has already been marked as deleted
        print('Image at index $index is already deleted.');
      }
    } else {
      // Index is out of bounds
      print('Invalid index $index. Unable to delete image.');
    }
  }

  List<dynamic> getFilteredImagesData() {
    return imagesDataList
        .asMap()
        .entries
        .where((entry) => entry.value != null) // Exclude null (deleted) images
        .map((entry) => entry.value)
        .toList();
  }

  // When ready to submit changes, send only updated images
  List<dynamic> getFinalImageList() {
    List<dynamic> finalList = List.from(imagesDataList);
    for (int index in deletedImagesList) {
      finalList[index] = null; // Mark deleted images as null
    }
    return finalList; // Return the final list to be sent to the API
  }

  bool isLoading = false;
  String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';

  int? retailId;

  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<int?> postSurveyData(
      Map<String, dynamic> body, BuildContext context) async {
    try {
      setLoader(true);
      print("body guru ::::::::: $body");
      final response = await http.post(
        Uri.parse('$baseUrl/flutter-retail-audit/retail-audit'),
        //body: body,
        body: jsonEncode(body),
        headers: {
          'Content-Type': 'application/json',
          // add any additional headers here
        },
      );
      // Pretty print the body
      const JsonEncoder encoder = JsonEncoder.withIndent('  ');
      print("Final JSON Body:\n${encoder.convert(body)}");
      print('survey response: ${response.body}');

      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);
        retailId = decodedJson['retail_id'];

        return retailId;
      } else {
        Fluttertoast.showToast(msg: "Some Things Went Wrong!");
        debugPrint('Retail Id not get');
      }
    } catch (error) {
      Fluttertoast.showToast(msg: error.toString());
      // Handle network or other errors
      print('Error: $error');
    } finally {
      setLoader(false);
    }
    return null;
  }

  Future<List<SurveyData>> getSurveyFilteredData({
    Map<String, dynamic>? queryParams,
  }) async {
    try {
      setLoader(true);
      String endPoint = '$baseUrl/flutter-retail-audit/retail-audit?';

      final Uri requestUri =
      Uri.parse(endPoint).replace(queryParameters: queryParams);
      print('Request URL: $requestUri'); // Print the full request URL

      final response = await http.get(requestUri);

      if (response.statusCode == 200) {
        final decodedJson = jsonDecode(response.body);
        print('Survey response: ${response.body}');

        List<dynamic> dynamicItemList = decodedJson['items'] ?? [];

        if (dynamicItemList.isEmpty) {
          print('No survey data available for the selected filters');
          // You can handle this case in the UI, e.g., show a message to the user
        }

        List<SurveyData> surveyDataList =
        dynamicItemList.map((e) => SurveyData.fromJson(e)).toList();

        surveryDataList.clear();
        surveryDataList.addAll(surveyDataList);

        notifyListeners();

        print('Survey data count: ${surveryDataList.length}');
        return surveyDataList;
      } else {
        print('Error: ${response.statusCode} - ${response.reasonPhrase}');
        throw Exception('Failed to load data: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Exception: $e');
      return [];
    } finally {
      setLoader(false);
    }
  }

  Future<List<SurveyData>> getSurveyData({int? offset}) async {
    try {
      setLoader(true);
      final response = await http.get(
        offset != null
            ? Uri.parse(
            '$baseUrl/flutter-retail-audit/retail-audit?offset=$offset')
            : Uri.parse('$baseUrl/flutter-retail-audit/retail-audit'),
      );

      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        surveryDataList.clear();
        surveryDataList =
            dynamicItemList.map((e) => SurveyData.fromJson(e)).toList();
        notifyListeners();

        print('survey data length: ${surveryDataList.length}');
        return surveryDataList;
      }
    } catch (e) {
      print('Exceptioncheck: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return surveryDataList;
  }

  Future<List<SurveyData>> getSurpriseSurveyData({int? offset}) async {
    try {
      setLoader(true);
      final response = await http.get(
        offset != null
            ? Uri.parse(
            '$baseUrl/flutter-retail-audit/surprise-audit?offset=$offset')
            : Uri.parse('$baseUrl/flutter-retail-audit/surprise-audit'),
      );
      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('surprise response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        surpriseDataList.clear();
        surpriseDataList =
            dynamicItemList.map((e) => SurveyData.fromJson(e)).toList();
        notifyListeners();

        print('surprise data length: ${surpriseDataList.length}');
        return surpriseDataList;
      }
    } catch (e) {
      print('Exceptioncheck: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return surpriseDataList;
  }

  Future<dynamic> deleteSurveyData(
      BuildContext context, String? retailId) async {
    try {
      setLoader(true);
      final response = await http.delete(
        Uri.parse(
            '$baseUrl/flutter-retail-audit/retail-audit?retail_id=$retailId'),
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
    }

    setLoader(false);
    //return surveryDataList;
  }

  Future<void> editSurveyForm(
      Map<String, dynamic> body, BuildContext context, String retailId) async {
    try {
      setLoader(true);

      final response = await http.put(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/retail-audit?retail_id=$retailId'),
        body: jsonEncode(
            body), // Use jsonEncode to convert the body to JSON format
        headers: {
          'Content-Type':
          'application/json', // Specify the content type as JSON
        },
      );

      print('put response: ${response.body}');

      if (response.statusCode == 200) {
        Navigator.push(context, MaterialPageRoute(builder: (_) {
          return const BootomNavigation();
        }));
        Fluttertoast.showToast(msg: "Data updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Data update failed with status code");
        // Handle the error appropriately based on the status code or response body.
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

  Future<void> imagePutPostData(
      Map<String, dynamic> body, BuildContext context, int? retailId) async {
    try {
      setLoader(
          true); // Assuming this function is correctly defined elsewhere in your code

      final response = await http.put(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/retail_audit_images?idd=$retailId'),
        body: jsonEncode(body),
        headers: {'Content-Type': 'application/json'},
      );
      print("data before${response}");
      print('data after Response: ${response.body}');
      print('Status Code: ${response.statusCode}');
      // print("${response.body}");
      if (response.statusCode == 200) {
        Fluttertoast.showToast(msg: "Survey created successfully!");
        // Navigator.push(context, MaterialPageRoute(builder: (_) {
        //   return const BootomNavigation();
        // }));
        //Show  dialog for navigation choice
        if (retailId == null) {
          Fluttertoast.showToast(msg: "Retail ID is required!");
        } else {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text("Navigate to Stock Screen?"),
                content: const Text("Do you want to go to the stock screen?"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the dialog
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return AddStock(retailId: retailId); // Pass retailId
                      }));
                    },
                    child: const Text("Yes"),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context); // Close the dialog
                      Navigator.push(context, MaterialPageRoute(builder: (_) {
                        return BootomNavigation();
                      }));
                    },
                    child: const Text("No"),
                  ),
                ],
              );
            },
          );
        }
        print('Form submitted successfully');
        // Successful response, handle the data here
      } else {
        // Handle error
        Fluttertoast.showToast(msg: "Some Things Went Wrong!");
        print('Form not submitted. Status Code: ${response.statusCode}');
        // print('Error: ${response.reasonPhrase}');
      }
    } catch (error) {
      setLoader(false);
      // Handle network or other errors
      print('Error: $error');
    } finally {
      setLoader(false);
    }
  }

  Future<Imagesdata> getImagesData({String? reatilId}) async {
    try {
      setLoader(true);
      final response = await http.get(
        Uri.parse(
            'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/retail_audit_images?retail_id=$reatilId'),
      );
      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print('images response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        imagesDataList.clear();
        imagesDataList =
            dynamicItemList.map((e) => Imagesdata.fromJson(e)).toList();
        notifyListeners();

        print('retail_id: ${imagesDataList.first.retailId}');
        return imagesDataList[0];
      }
    } catch (e) {
      // ignore: avoid_print
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    return imagesDataList[0];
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
    }
    return null;
  }

  Future<List<SurveyDetails>> getSurveyDetails() async {
    try {
      setLoader(true);
      final response = await http.get(Uri.parse(
          'http://119.63.139.121:8081/ords/sabroso_ords/flutter-retail-audit/survey_details?auditor_id=$userId'));
      final decodedJson = jsonDecode(response.body);

      // ignore: avoid_print
      print(' survey response: ${response.body}');
      if (response.statusCode == 200) {
        List<dynamic> dynamicItemList = decodedJson['items'];
        surveyDetailList.clear();
        surveyDetailList =
            dynamicItemList.map((e) => SurveyDetails.fromJson(e)).toList();
        notifyListeners();

        print('survey details: ${surveyDetailList.first.customer}');
        return surveyDetailList;
      }
    } catch (e) {
      print('Exception: $e'); // Print the actual exception message
    } finally {
      setLoader(false);
    }

    setLoader(false);
    return surveyDetailList;
  }
}