import 'package:google_fonts/google_fonts.dart';

import 'package:flutter/material.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:user_app/PhoneAuthFiles/otp_screen.dart';

class AuthScreen extends StatefulWidget {
  @override
  _AuthScreenState createState() => new _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> with TickerProviderStateMixin {
  TextEditingController _phoneNumber = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
// resizeToAvoidBottomInset: false,
      body: SingleChildScrollView(
        child: new Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: <Widget>[
              Container(
                padding: EdgeInsets.only(top: 20.0),
                child: new Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20),
                      child: SizedBox(
                          height: 150,
                          child: Image.asset("assets/images/logo.png")),
                    )
                    // Text(
                    //   "Kitchen",
                    //   style: TextStyle(
                    //     color: Colors.white,
                    //     fontSize: 40.0,
                    //   ),
                    // ),
                    // Text(
                    //   "Mart",
                    //   style: TextStyle(
                    //       color: Colors.white,
                    //       fontSize: 40.0,
                    //       fontWeight: FontWeight.bold),
                    // ),
                  ],
                ),
              ),
              // SizedBox(height: 150,),
              Column(
                children: <Widget>[
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 20),
                    width: MediaQuery.of(context).size.width * 0.7,
                    child: Text(
                      "Chhatarpur's Largest Online Grocery App",
                      style: GoogleFonts.roboto(
                          color: Color(0xff0b4f6c),
                          fontWeight: FontWeight.bold,
                          fontSize: 26),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  // SizedBox(height: 50,),
                  // Container(
                  //   height: 190,
                  //   width: 270,
                  //   child: Image.asset("assets/icons/store.png"),
                  // )
                  // Text(
                  //   "Fast Service",
                  //   style: GoogleFonts.acme(
                  //       color: Colors.white,
                  //       fontWeight: FontWeight.bold,
                  //       fontSize: 22),
                  //   textAlign: TextAlign.center,
                  // ),
                  // Text(
                  //   "Good Quality",
                  //   style: GoogleFonts.acme(
                  //       color: Colors.white,
                  //       fontWeight: FontWeight.bold,
                  //       fontSize: 22),
                  //   textAlign: TextAlign.center,
                  // ),
                  // Text(
                  //   "Fair Prices",
                  //   style: GoogleFonts.acme(
                  //       color: Colors.white,
                  //       fontWeight: FontWeight.bold,
                  //       fontSize: 22),
                  //   textAlign: TextAlign.center,
                  // ),
                ],
              ),
              // PhoneLogin()
              Container(
                width: MediaQuery.of(context).size.width * 0.80,
                padding: EdgeInsets.symmetric(vertical: 20),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 0),
                  child: TextFormField(
                    maxLength: 10,
                    keyboardType: TextInputType.number,
                    controller: _phoneNumber,
                    autofocus: true,
                    onChanged: (text) {
                      // validate(state);
                    },
                    decoration: InputDecoration(
                      labelText: "10 digit mobile number",
                      prefix: Container(
                        padding: EdgeInsets.all(4.0),
                        child: Text(
                          "+91",
                          style: TextStyle(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                    // autovalidate: true,
                    autocorrect: false,
                    maxLengthEnforced: true,
                    // validator: (value) {
                    //   // return !isValid
                    //   //     ? 'Please provide a valid 10 digit phone number'
                    //   //     : null;
                    // },
                  ),
                ),
              ),
              InkWell(
                onTap: () {
                  print('login pressed');
                  if (_phoneNumber.text.length == 10) {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OTPScreen(
                            mobileNumber: _phoneNumber.text,
                          ),
                        ));

                    // Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //         builder: (context) => BottomNavigationScreen()));
                    // dummyshared();
                  } else {
                    print("In valid number");
                    showDialog(
                        context: context,
                        builder: (context) {
                          return Dialog(
                            child: Container(
                              padding: EdgeInsets.all(20),
                              height: 100,
                              width: 100,
                              child: Center(
                                  child: Text(
                                "Please Enter Proper 10 Digit Number",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500, fontSize: 20),
                                textAlign: TextAlign.center,
                              )),
                            ),
                          );
                        });
                  }
                },
                child: Container(
                  height: 60,
                  width: MediaQuery.of(context).size.width * 0.80,
                  child: Center(
                      child: Text(
                    "Login",
                    style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 18,
                        color: Colors.white),
                  )),
                  decoration: BoxDecoration(
                      // color: Color(0xffebebeb),
                      gradient: LinearGradient(
                          colors: [Color(0xfffd544d), Color(0xfffc2865)]),
                      borderRadius: BorderRadius.circular(20)),
                ),
              )
            ]),
      ),
    );
  }

//   void dummyshared() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     prefs.setString("name", "neelam");
//     prefs.setString("email", "constant");
//     prefs.setString("phone", "9039123139");
//     prefs.setString("user_id", "OHuSEUNMtAQ6VQSViyATyO0pCYG2");
//   }
}
