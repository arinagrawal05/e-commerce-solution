import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'auth.dart';
import 'home.dart';
import 'package:flutter/material.dart';

class App extends StatefulWidget {
  App({Key key}) : super(key: key);

  @override
  _AppState createState() => _AppState();
}

class _AppState extends State<App> {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  FirebaseUser user;

  @override
  void initState() {
    super.initState();
  }

//   void getCurrentUser() async {
//     // FirebaseUser _user = await _firebaseAuth.currentUser();
//     // setState(() {
//     //   user = _user;
//     // });

//       FirebaseAuth.instance.currentUser().then((user){
// if(user ==null){
//   print("New customer");
//   print(user.uid);
//     Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => App())
//               );
// }else{
//     print("Old Customer");
//      Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => BottomNavigationScreen())
//               );
// }
//         });

//   //      print("object");
//   //        SharedPreferences prefs = await SharedPreferences.getInstance();
//   // bool old_user = await prefs.getBool("isLoggedIn");
//   // print(old_user);
//   }

  @override
  Widget build(BuildContext context) {
    print(user);
    return Scaffold(body: AuthScreen());
  }
}
