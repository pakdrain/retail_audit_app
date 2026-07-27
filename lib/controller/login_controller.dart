import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../models/login_model.dart';
import 'package:http/http.dart' as http;

import '../services/shared_pref_service.dart';
import '../ui/widgets/navigation_bar.dart';
import '../ui/widgets/test.dart';
class LogInController extends ChangeNotifier {
 // List<Login> loginList = [];

  // dynamic regions; // Use dynamic to handle both int and String
  bool isLoading = false;
  //String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';
 String baseUrl = 'http://119.63.139.121:8081/ords/sabroso_ords';
  //String baseUrl = 'http://203.99.177.139:8080/ords/sabroso_ords';

  setLoader(bool value) {
    isLoading = value;
    notifyListeners();
  }

  Future<bool> postlogin(
      Map<String, dynamic> body, // This 'body' can have dynamic values
      BuildContext context, {
        required String userName, // Changed to required String
        required String password, // Changed to required String
      }) async {
    // Access the LoginController to use setLoader
    final loginController = Provider.of<LogInController>(context, listen: false);

    try {
      loginController.setLoader(true); // Set loader via controller

      // Create a new map where all values are guaranteed to be strings for the request body.
      Map<String, String> requestBody = {
        'p_username': userName,
        'p_password': password,
      };

      // Iterate through the 'body' parameter and convert its dynamic values to strings.
      body.forEach((key, value) {
        requestBody[key] = value.toString(); // Convert all values to String
      });

      final response = await http.post(
        Uri.parse('$baseUrl/flutter-retail-audit/login-retai-audit'),
        body: requestBody, // Use the new requestBody map
        headers: {
          'Content-Type': 'application/x-www-form-urlencoded',
        },
      );

      print('Log in response: ${response.body}');

      if (response.statusCode == 200) {
        Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        int code = jsonResponse['code'];
        String status = jsonResponse['status'];

        if (code == 2) {
          // --- THIS IS THE CRUCIAL PART ---
          await AppPreferences.setString(AppPreferences.userID, userName);
          await AppPreferences.setString(AppPreferences.pass, password);

// ✅ Check if set successfully
          final savedUser = await AppPreferences.getString(AppPreferences.userID);
          final savedPass = await AppPreferences.getString(AppPreferences.pass);

          print("Saved UserID: $savedUser");
          print("Saved Password: $savedPass");
          // --- END CRUCIAL PART ---

          Fluttertoast.showToast(msg: "Login Successfully");

          // Navigate to your main app screen and clear the navigation stack
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => BootomNavigation()), // Assuming BootomNavigation is CustomBottomNavigationBar
                (Route<dynamic> route) => false, // Clears all previous routes
          );
          return true;
        } else {
          Fluttertoast.showToast(msg: "Enter Correct UserId & Password");
          return false; // Login failed
        }
      } else {
        debugPrint("Not logged in: ${response.statusCode}");
        Fluttertoast.showToast(msg: "Login failed with status: ${response.statusCode}");
        return false; // Login failed due to non-200 status
      }
    } catch (error) {
      Fluttertoast.showToast(msg: "Error: $error");
      print('Error: $error');
      return false; // Login failed due to exception
    } finally {
      loginController.setLoader(false); // Ensure loader is always turned off
    }
  }

  // Future<bool> postlogin(
  //     Map<String, dynamic> body,
  //     BuildContext context, {
  //       dynamic userName,
  //       dynamic password,
  //     }) async {
  //   try {
  //     setLoader(true);
  //
  //     final response = await http.post(
  //       Uri.parse('$baseUrl/flutter-retail-audit/login-retai-audit'),
  //       body: {
  //         'p_username': userName,
  //         'p_password': password,
  //       }..addAll(body),
  //       headers: {
  //         'Content-Type': 'application/x-www-form-urlencoded',
  //         // add any additional headers here
  //       },
  //     );
  //
  //     print('Log in response: ${response.body}');
  //
  //     if (response.statusCode == 200) {
  //       // Assuming the response body is in JSON format
  //       Map<String, dynamic> jsonResponse = jsonDecode(response.body);
  //       int code = jsonResponse['code'];
  //       String status = jsonResponse['status'];
  //        if (code == 2) {
  //          AppPreferences.setString(AppPreferences.userID, body['']);
  //          AppPreferences.setString(AppPreferences.pass, "pass");
  //         Navigator.push(context, MaterialPageRoute(builder: (_) {
  //           return BootomNavigation();
  //         }));
  //         Fluttertoast.showToast(msg: "Login Successfully");
  //         return true;
  //       } else {
  //         Fluttertoast.showToast(msg: "Enter Correct UserId & Password");
  //       }
  //     } else {
  //       debugPrint("Not logged in: ${response.statusCode}");
  //     }
  //   } catch (error) {
  //     Fluttertoast.showToast(msg: error.toString());
  //     // Handle network or other errors
  //     print('Error: $error');
  //   } finally {
  //     setLoader(false);
  //   }
  //
  //   return false;
  // }
}