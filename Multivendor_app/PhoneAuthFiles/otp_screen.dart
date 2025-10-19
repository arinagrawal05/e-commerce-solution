import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:user_app/screen/bottom_nav_bar.dart';
import 'package:user_app/service/apiservice.dart';

import 'home.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';

import './otp_input.dart';

class OTPScreen extends StatefulWidget {
  final String mobileNumber;
  OTPScreen({
    Key key,
    @required this.mobileNumber,
  })  : assert(mobileNumber != null),
        super(key: key);

  @override
  _OTPScreenState createState() => _OTPScreenState();
}

class _OTPScreenState extends State<OTPScreen> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

// setLoggedIn(String id) async{
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   prefs.setBool("isLoggedIn", true);
//   prefs.setString("auth_id", id);
//   print("shared prefrences set $id");
//   print(id);
// }

  /// Control the input text field.
  TextEditingController _pinEditingController = TextEditingController();

  /// Decorate the outside of the Pin.
  PinDecoration _pinDecoration =
      UnderlineDecoration(enteredColor: Colors.black, hintText: '******');

  bool isCodeSent = false;
  String _verificationId;

  @override
  void initState() {
    super.initState();
    _onVerifyCode();
  }

  @override
  Widget build(BuildContext context) {
    print("isValid - $isCodeSent");
    print("mobiel ${widget.mobileNumber}");
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   elevation: 0.0,
      //   leading: IconButton(
      //     icon: Icon(
      //       Icons.arrow_back_ios,
      //     ),
      //     color: Colors.white,
      //     onPressed: () {
      //       Navigator.pop(context);
      //     },
      //   ),
      //   backgroundColor: ColorPlatte.primaryColor ,
      //   bottom: PreferredSize(
      //     child: Container(
      //       padding: EdgeInsets.only(left: 16.0, bottom: 16, top: 4),
      //       color: Colors.white,
      //       child: Row(
      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //         children: <Widget>[
      //           Column(
      //             crossAxisAlignment: CrossAxisAlignment.start,
      //             children: <Widget>[
      //               Text(
      //                 "Verify Details",
      //                 style: TextStyle(
      //                     fontSize: 22.0, fontWeight: FontWeight.bold),
      //               ),
      //               SizedBox(
      //                 height: 8,
      //               ),
      //               Text(
      //                 "OTP sent to ${widget.mobileNumber}",
      //                 style: TextStyle(
      //                     fontSize: 16.0, fontWeight: FontWeight.bold),
      //               ),
      //             ],
      //           ),
      //         ],
      //       ),
      //     ),
      //     preferredSize: Size.fromHeight(100),
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            Container(
              padding: EdgeInsets.symmetric(vertical: 50),
              child: SizedBox(
                  height: 150, child: Image.asset("assets/images/logo.png")),
            ),
            Container(
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(
                  borderRadius:
                      BorderRadius.only(topLeft: Radius.circular(100)),
                  color: Color(0xffcbf5ff)),
              height: MediaQuery.of(context).size.height - 250,
              child: Column(
                children: <Widget>[
                  Padding(
                    padding: const EdgeInsets.only(top: 30, bottom: 15),
                    child: Text(
                      "Verification Code",
                      style: TextStyle(
                          color: Color(0xff0b4f6c),
                          fontSize: 26,
                          fontWeight: FontWeight.w800),
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width * 0.8,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        "Please enter the verification code sent to +91" +
                            widget.mobileNumber,
                        style: TextStyle(
                            color: Color(0xff0b4f6c),
                            fontSize: 18,
                            fontWeight: FontWeight.w400),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 150,
                    width: 150,
                    child: Image.asset("assets/icons/otpicon.png"),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: PinInputTextField(
                      pinLength: 6,
                      decoration: _pinDecoration,
                      controller: _pinEditingController,
                      autoFocus: true,
                      textInputAction: TextInputAction.done,
                      onSubmit: (pin) {
                        if (pin.length == 6) {
                          _onFormSubmitted();
                        } else {
                          showToast("Invalid OTP", Colors.red);
                        }
                      },
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      if (_pinEditingController.text.length == 6) {
                        _onFormSubmitted();
                      } else {
                        showToast("Invalid OTP", Colors.red);
                      }
                    },
                    child: Container(
                      margin: EdgeInsets.only(top: 20),
                      height: 60,
                      width: MediaQuery.of(context).size.width * 0.80,
                      child: Center(
                          child: Text(
                        "Verify",
                        style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 18,
                            color: Color(0xfffbfffe)),
                      )),
                      decoration: BoxDecoration(
                          // color: Color(0xffebebeb),
                          gradient: LinearGradient(
                              colors: [Color(0xfffd544d), Color(0xfffc2865)]),
                          borderRadius: BorderRadius.circular(20)),
                    ),
                  ),
                  Container(
                    margin: EdgeInsets.only(top: 14),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          child: Text(
                            "Facing trouble with OTP?",
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 16,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            _launchURL(
                                "whatsapp://send?phone=919893854119&text=Hello Kitchen kart, I am Facing some Technical issue while logging in into your app. My phone number is " +
                                    widget.mobileNumber.toString() +
                                    ". Please Help me!");
                          },
                          child: Container(
                            child: Text(
                              " Get Support",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w800,
                                fontSize: 17,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),

            // Padding(
            //   padding: const EdgeInsets.all(16.0),
            //   child: PinInputTextField(
            //     pinLength: 6,
            //     decoration: _pinDecoration,
            //     controller: _pinEditingController,
            //     autoFocus: true,
            //     textInputAction: TextInputAction.done,
            //     onSubmit: (pin) {
            //       if (pin.length == 6) {
            //         _onFormSubmitted();
            //       } else {
            //         showToast("Invalid OTP", Colors.red);
            //       }
            //     },
            //   ),
            // ),
            // Container(
            //   padding: EdgeInsets.all(16),
            //   child: Center(
            //     child: SizedBox(
            //       width: MediaQuery.of(context).size.width * 0.8,
            //       child: RaisedButton(
            //         color: Theme.of(context).primaryColor,
            //         shape: RoundedRectangleBorder(
            //             borderRadius: BorderRadius.circular(0.0)),
            //         child: Text(
            //           "ENTER OTP",
            //           style: TextStyle(
            //               color: Colors.white,
            //               fontSize: 18.0,
            //               fontWeight: FontWeight.bold),
            //         ),
            //         onPressed: () {
            // if (_pinEditingController.text.length == 6) {
            //   _onFormSubmitted();
            // } else {
            //   showToast("Invalid OTP", Colors.red);
            // }
            //         },
            //         padding: EdgeInsets.all(16.0),
            //       ),
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }

  _launchURL(String url) async {
    // const url = 'https://flutter.dev';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  void showToast(message, Color color) {
    print(message);
    Fluttertoast.showToast(
        msg: message,
        toastLength: Toast.LENGTH_LONG,
        gravity: ToastGravity.CENTER,
        // timeInSecForIos: 2,
        backgroundColor: color,
        textColor: Colors.white,
        fontSize: 16.0);
  }

  void _onVerifyCode() async {
    print("on verify code function executed");
    setState(() {
      isCodeSent = true;
    });
    final PhoneVerificationCompleted verificationCompleted =
        (AuthCredential phoneAuthCredential) {
      _firebaseAuth
          .signInWithCredential(phoneAuthCredential)
          .then((AuthResult value) {
        if (value.user != null) {
          checkUserAndNavigate(value.user);
          // Handle loogged in state

          //         if(value.additionalUserInfo.isNewUser)
          //         {
          //            print(value.user.phoneNumber);
          //                print(value.user.phoneNumber);
          //                    print(value.user.phoneNumber);
          //                        print(value.user.uid);
          //         // Navigator.pushAndRemoveUntil(
          //         //     context,
          //         //     MaterialPageRoute(
          //         //       builder: (context) => HomePage(
          //         //         user: value.user,
          //         //         phnnum: int.parse(value.user.phoneNumber),
          //         //         id: value.user.uid.toString(),
          //         //       ),
          //         //     ),
          //         //     (Route<dynamic> route) => false);
          // //  setLoggedIn(value.user.uid);
          //         }
          //         else
          //         {
          //           print(value.user.phoneNumber);
          //         // Navigator.pushAndRemoveUntil(
          //         //     context,
          //         //     MaterialPageRoute(
          //         //       builder: (context) => HomeOld(
          //         //         user: value.user,

          //         //       ),
          //         //     ),
          //         //     (Route<dynamic> route) => false);

          //              Navigator.pushAndRemoveUntil(
          //             context,
          //             MaterialPageRoute(
          //               builder: (context) => BottomNavigationScreen()
          //             ),
          //             (Route<dynamic> route) => false);

          //         }
          // setLoggedIn(value.user.uid);
        } else {
          showToast("Error validating OTP, try again", Colors.red);
        }
      }).catchError((error) {
        showToast("Try again in sometime", Colors.red);
      });
    };
    final PhoneVerificationFailed verificationFailed =
        (AuthException authException) {
      showToast(authException.message, Colors.red);
      setState(() {
        isCodeSent = false;
      });
    };

    final PhoneCodeSent codeSent =
        (String verificationId, [int forceResendingToken]) async {
      _verificationId = verificationId;
      setState(() {
        _verificationId = verificationId;
      });
    };
    final PhoneCodeAutoRetrievalTimeout codeAutoRetrievalTimeout =
        (String verificationId) {
      _verificationId = verificationId;
      setState(() {
        _verificationId = verificationId;
      });
    };

    // TODO: Change country code

    await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: "+91${widget.mobileNumber}",
        timeout: const Duration(seconds: 60),
        verificationCompleted: verificationCompleted,
        verificationFailed: verificationFailed,
        codeSent: codeSent,
        codeAutoRetrievalTimeout: codeAutoRetrievalTimeout);
  }

  void _onFormSubmitted() async {
    AuthCredential _authCredential = PhoneAuthProvider.getCredential(
        verificationId: _verificationId, smsCode: _pinEditingController.text);
    print("on form submitted function executed");
    _firebaseAuth
        .signInWithCredential(_authCredential)
        .then((AuthResult value) {
      if (value.user != null) {
        // Handle loogged in state
        print(value.user.phoneNumber);
        print(value.user.uid);
        print(value.user.uid);
        print(value.user.uid);
        checkUserAndNavigate(value.user);
//           if(value.additionalUserInfo.isNewUser){
//             print("new user");
//  Navigator.pushAndRemoveUntil(
//             context,
//             MaterialPageRoute(
//               builder: (context) => HomePage(
//                 user: value.user,
//                 phnnum: value.user.phoneNumber,
//                 id:  value.user.uid
//               ),
//             ),
//             (Route<dynamic> route) => false);
//           }else{
//             print("old user");
//  Navigator.pushAndRemoveUntil(
//             context,
//             MaterialPageRoute(
//               builder: (context) => BottomNavigationScreen()
//             ),
//             (Route<dynamic> route) => false);
//           }
//         print("code herer");

      } else {
        showToast("Error validating OTP, try again", Colors.red);
      }
    }).catchError((error) {
      showToast("Something went wrong, $error", Colors.red);
    });
  }

  checkUserAndNavigate(FirebaseUser user) {
    print("checkusernaviagte executed");
    ApiService.getAllProducts(user.uid).then((status) {
      print(status);
      if (true) {
        print("checkusernaviagte executed here user is new");

        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  HomePage(user: user, phnnum: user.phoneNumber, id: user.uid),
            ),
            (Route<dynamic> route) => false);
      } else {
        // FirebaseAnalytics().logEvent(
        //     name: "old_user_login", parameters: {"user_id": user.uid});
        print("checkusernaviagte executed here user is old");
        setLogginTrue();
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (context) => BottomNavigationScreen()),
            (Route<dynamic> route) => false);
      }
    });
  }

  setLogginTrue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool("login", true).then((onValue) {
      print("set loggedin true");
    });
  }
}
