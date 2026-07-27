import 'dart:async';
import 'package:flutter/material.dart';
import 'package:keep_screen_on/keep_screen_on.dart';
import 'package:retail_audit_app/ui/screens/login_screen.dart';
import '../../constants/constants.dart';
import '../../services/shared_pref_service.dart';
import '../widgets/navigation_bar.dart';

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    KeepScreenOn.turnOn(withAllowLockWhileScreenOn: true);
    _checkLoginAndNavigate();
  }

  Future<void> _checkLoginAndNavigate() async {
    // First check login status
    final isLoggedIn = await _checkLoginStatus();

    // Wait for 3 seconds (minimum splash screen duration)
    await Future.delayed(Duration(seconds: 3));

    // Navigate based on login status
    if (isLoggedIn) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => BootomNavigation()),
      );
    } else {
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => LoginScreen()));
    }
  }

  Future<bool> _checkLoginStatus() async {
    final userId = await AppPreferences.getString(AppPreferences.userID);
    final password = await AppPreferences.getString(AppPreferences.pass);
    print('Saved userId: $userId');
    print('Saved password: $password');
    return userId != null && userId.isNotEmpty && password != null && password.isNotEmpty;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          return Container(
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
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Image.asset('assets/images/sabroso_logo.png'),
                  SizedBox(height: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}