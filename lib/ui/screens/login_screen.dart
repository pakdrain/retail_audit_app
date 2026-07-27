import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../../constants/constants.dart';
import '../../controller/login_controller.dart';
import '../../services/shared_pref_service.dart';
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool  isChecked = false;

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      String?  userId =  AppPreferences.getString(AppPreferences.userID);
      if(userId != null){
        isChecked = true;
      }
      userIdController.text = userId ?? '';
    });

    super.initState();
  }
  final passwordController = TextEditingController();
  final  _currentpasswordController = TextEditingController();
  final  _confirmPasswordController = TextEditingController();
  final userIdController = TextEditingController();
  final _passwordController = TextEditingController();
  bool  isVisible = false;
  @override
  void dispose(){
    passwordController.dispose();
    userIdController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _currentpasswordController.dispose();
    super.dispose();
  }
  bool _obscureText = true;
  bool _obsecureText1 = false;
  bool _isVisible = false;
  bool _isVisible1 = false;
  Widget buildForgotPass(){
    return GestureDetector(
      onTap: (){
        setState(() {
          buildforgetdialog();
        });
      },
      child: Container(
        alignment: Alignment.center,
        child: Text(
          'Forget Password',
          style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,fontFamily: 'avenirMedium.ttf'
          ),
        ),
      ),
    );
  }

  Future buildforgetdialog(){

    return showDialog(context: context, builder: (BuildContext context){
      return AlertDialog(
        backgroundColor: ConstColors.blueColors,
        // insetPadding: EdgeInsets.symmetric(horizontal: 30, vertical: 30),
        title: Text('Reset Password', style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf'),),
        content: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                  color: ConstColors.greenColor,
                  borderRadius: BorderRadius.circular(6)
              ),
              child: StatefulBuilder(
                  builder: (context, builderState) {
                    return TextField(
                      controller: _currentpasswordController, //assign the controller
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          hintText: 'Current Password',
                          suffixIcon: IconButton(icon: Icon(_isVisible1==true? Icons.visibility : Icons.visibility_off),
                            onPressed: (){
                              if (_isVisible1){
                                _isVisible1 = false;
                              }else{
                                _isVisible1 = true;
                              }
                              builderState((){});
                              setState(() {
                              });
                            },
                          ),
                          hintStyle: TextStyle(color: Colors.white),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6)
                          )
                      ),
                      obscureText: !_isVisible1,
                    );
                  }
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                  color: ConstColors.greenColor,
                  borderRadius: BorderRadius.circular(6)
              ),
              child: StatefulBuilder(
                  builder: (context, builderState) {
                    return TextField(
                      controller: _passwordController, //assign the controller
                      style: TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          hintText: 'New Password',
                          suffixIcon: IconButton(icon: Icon(_isVisible==true? Icons.visibility : Icons.visibility_off),
                            onPressed: (){
                              if (_isVisible){
                                _isVisible = false;
                              }else{
                                _isVisible = true;
                              }
                              builderState((){});
                              setState(() {
                              });
                            },
                          ),
                          hintStyle: TextStyle(color: Colors.white),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6)
                          )
                      ),
                      obscureText: !_isVisible,
                    );
                  }
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                  color: ConstColors.greenColor,
                  borderRadius: BorderRadius.circular(6)
              ),
              child: StatefulBuilder(
                  builder: (context,builderState) {
                    return TextField(
                      controller: _confirmPasswordController,
                      style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                      decoration: InputDecoration(
                          isDense: true,
                          contentPadding: EdgeInsets.all(8),
                          hintText: ('Confirm Password' ),
                          suffixIcon: IconButton(icon: Icon(_obsecureText1==true? Icons.visibility : Icons.visibility_off),
                            onPressed: (){
                              if (_obsecureText1){
                                _obsecureText1 = false;
                              }else{
                                _obsecureText1 = true;
                              }
                              builderState((){});
                              setState(() {
                              });
                            },
                          ),
                          hintStyle: TextStyle(color: Colors.white),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(6)
                          )
                      ),
                      obscureText: !_obsecureText1,
                    );
                  }
              ),
            ),
          ],
        ),
        actions: <Widget>[
          TextButton(onPressed: (){
            Navigator.of(context).pop();
          }, child: Text('Cancel', style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf'),)
          ),
          TextButton(onPressed: (){
            // check if password match
            if(_passwordController.text == _confirmPasswordController.text){
              Navigator.of(context).pop();
              Fluttertoast.showToast(msg: "Password changed");
            }else{
              //password do not match
              print("The passwords do not match");
              Fluttertoast.showToast(msg: "Password must be same",);
            }
          }, child:Text('Confirm', style: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf'),) )
        ],
      );
    },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:
      LayoutBuilder(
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
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: MediaQuery
                            .of(context)
                            .size
                            .width * 1.0,
                        height: MediaQuery
                            .of(context)
                            .size
                            .height * 0.13,
                        child:
                        Row(
                          children: [
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.orange.shade400,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.09,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,

                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: ConstColors.purpleColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.6),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.09,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,

                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.orange.shade400,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: ConstColors.purpleColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.orange.shade400,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: ConstColors.purpleColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.orange.shade400,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: ConstColors.purpleColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.orange.shade400,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: ConstColors.purpleColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.08,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.orange.shade400,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.09,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                            Column(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: ConstColors.purpleColor,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.7),
                                          spreadRadius: 3,
                                          blurRadius: 6,
                                          offset: Offset(0,
                                              5), // changes position of shadow
                                        ),
                                      ],
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(80),
                                          bottomRight: Radius.circular(80))
                                  ),
                                  width: MediaQuery
                                      .of(context)
                                      .size
                                      .width * 0.09,
                                  height: MediaQuery
                                      .of(context)
                                      .size
                                      .height * 0.13,
                                )
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Container(
                    width: MediaQuery
                        .of(context)
                        .size
                        .width * 1,
                    height: MediaQuery
                        .of(context)
                        .size
                        .height * 0.28,
                    child: Image.asset('assets/images/sabroso_logo.png'),
                  ),
                  Text('Welcome To Retail Audit',
                    style: TextStyle(fontSize: 26, color: Colors.white,fontFamily: 'avenirMedium.ttf'),),
                  SizedBox(height: 50),
                  SizedBox(
                    height: 45,
                    width: 320,
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(30),
                              bottomLeft: Radius.circular(10),
                              bottomRight: Radius.circular(30))
                      ),
                      child: TextField(
                        controller: userIdController,
                        style: TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          hintText: 'User ID',
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          hintStyle: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                          suffixIcon: Container(
                            width: 50,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100)
                            ),
                            child: IconButton(
                              icon: Icon(Icons.person, size: 30,
                                color: ConstColors.purpleColor,),
                              onPressed: () {},
                            ),
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20,),
                  SizedBox(
                    height: 45,
                    width: 320,
                    child: Container(
                      decoration: BoxDecoration(
                          color: Colors.black54,
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(30),
                              bottomLeft: Radius.circular(10),
                              bottomRight: Radius.circular(30))
                      ),
                      child: TextField(
                        style: TextStyle(color: Colors.white),
                        controller: passwordController,
                        obscureText: _obscureText,
                        decoration: InputDecoration(

                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 5),
                          hintText: 'Password',
                          hintStyle: TextStyle(color: Colors.white,fontFamily: 'avenirMedium.ttf'),
                          suffixIcon: Container(
                            width: 50,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(100)
                            ),
                            child: IconButton(
                              style: ButtonStyle(
                                backgroundColor: MaterialStateProperty
                                    .resolveWith<Color>(
                                      (Set<MaterialState> states) {

                                    if (!_obscureText) {
                                      return Colors.orange.shade400;
                                    }
                                    return Colors.white;
                                  },
                                ),
                              ),
                              alignment: Alignment.center,
                              icon: Icon(
                                _obscureText ? Icons.key_rounded : Icons.key,
                                // Changed for visibility icon
                                color: ConstColors.purpleColor,
                                size: 32,
                              ),
                              onPressed: () {
                                setState(() {
                                  _obscureText = !_obscureText;
                                });
                              },
                            ),
                          ),
                          border: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  Padding(
                    padding: const EdgeInsets.only(left: 28),
                    child: Container(
                      height: 20,
                      child: Row(children: <Widget>[
                        StatefulBuilder(
                            builder: (context, builderState) {
                              return Transform.scale(
                                scale: 1.3,
                                child:Checkbox(
                                  value: isChecked,
                                  side: BorderSide(color: ConstColors.white, width: 9.0),
                                  checkColor: ConstColors.orange,
                                  activeColor: ConstColors.white,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(5.0),

                                  ),
                                  onChanged:(bool? value) {
                                    if( isChecked == true){
                                      isChecked = false;
                                    }else{
                                      isChecked = true;
                                    }
                                    builderState((){});
                                    setState(() {
                                    });
                                  },
                                ),
                              );
                            }
                        ),
                        Text('Remember me', style: TextStyle(color: Colors.white, fontSize: 18,fontWeight: FontWeight.bold,fontFamily: 'avenirMedium.ttf'),)
                      ],),
                    ),
                  ),
                  //buildRemember(),
                  SizedBox(height: 35,),
                  SizedBox(
                    width: MediaQuery.of(context).size.width*0.7,
                    child: Consumer<LogInController>(
                        builder: (context, rac, c) {
                          return rac.isLoading
                              ? const Center(
                            child: SizedBox(
                                height: 30,
                                width: 30,
                                child: CircularProgressIndicator()),
                          ): MaterialButton(
// Inside your _LoginScreenState class's build method or a function callable from onPressed
                            onPressed: () async {
                              // Access the LoginController instance
                              final rac = Provider.of<LogInController>(context, listen: false);

                              // Prepare login data for the API call
                              final loginPage = {
                                "p_username": userIdController.text,
                                "p_password": passwordController.text,
                              };

                              // Call your API controller's postlogin method
                              final success = await rac.postlogin(
                                loginPage,
                                context,
                                userName: userIdController.text,
                                password: passwordController.text,
                              );

                              // Debugging prints (optional, but helpful)
                              print("Login success: $success");
                              print("Remember Me (isChecked): $isChecked");

                              if (success==true) {
                                setState(() {
                                  isChecked=!isChecked;
                                });
                                print("rhis is chexcked on$isChecked");
                              } else {
                                // Login failed, no action needed regarding 'Remember Me' state on preferences.
                                print("Login failed.");
                              }
                            },
                            // onPressed: ()async {
                            //   final loginPage = {
                            //     "p_username": userIdController.text,
                            //     "p_password": passwordController.text,
                            //   };
                            //   final success =    await rac.postlogin(loginPage, context,password: passwordController.text,userName: userIdController.text);
                            //   if(isChecked && success){
                            //     print(" check ;${isChecked}  suc: $success");
                            //     // AppPreferences.setString(AppPreferences.userID, userIdController.text);
                            //     // AppPreferences.setString(AppPreferences.pass, passwordController.text);
                            //   }
                            //
                            // },
                            height: 40,

                            color:ConstColors.yellowColor,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                                side: BorderSide(color: Colors.white,width: 2)
                            ),
                            child: Center(
                              child: Text("Login", style: TextStyle(fontSize: 20,fontFamily: 'avenirMedium.ttf'),),
                            ),
                          );

                        }
                    ),
                  ),
                  SizedBox(height: 20),
                  buildForgotPass(),
                ],
              ),
            ),
          );
        },
      ),
      resizeToAvoidBottomInset: false,
    );
    }
}