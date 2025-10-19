import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:admin_freshbazar_app/Shared/drawer.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Userscreen extends StatefulWidget {
  @override
  _UserscreenState createState() => _UserscreenState();
}

class _UserscreenState extends State<Userscreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text("Users Registered", style: GoogleFonts.montserrat()),
      ),
      drawer: Customdrawer(),
    );
  }
}
