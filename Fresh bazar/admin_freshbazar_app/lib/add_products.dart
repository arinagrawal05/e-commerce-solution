import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AddProductscreen extends StatefulWidget {
  String docId;
  AddProductscreen({this.docId});

  @override
  _AddProductscreenState createState() => _AddProductscreenState();
}

class _AddProductscreenState extends State<AddProductscreen> {
  TextEditingController _name = TextEditingController();
  TextEditingController _price = TextEditingController();
  TextEditingController _size = TextEditingController();
  TextEditingController _imgurl = TextEditingController();
  TextEditingController priceperunit = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text("Add Product", style: GoogleFonts.montserrat()),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            linput("Name", "Enter Your Product name",
                Icons.perm_identity_outlined, _name),
            linput("Price", "Enter Your Product Price",
                Icons.perm_identity_outlined, _price),
            linput("Size", "Enter Your Product Size",
                Icons.perm_identity_outlined, _size),
            linput("Image Url", "Enter Your Product URL",
                Icons.perm_identity_outlined, _imgurl),
            linput("Product per price", "Enter Your Product per unit",
                Icons.perm_identity_outlined, priceperunit),
            FlatButton(
                color: ColorPalatte.primaryColor,
                onPressed: () {
                  Navigator.pop(context);
                  FirebaseFirestore.instance.collection("Products").add({
                    "name": _name.text,
                    "size": _size.text,
                    "price": _price.text,
                    "imgurl": _imgurl.text,
                    "price_per_unit": priceperunit.text,
                  });
                },
                child: Text(
                  "Add Products",
                  style:
                      GoogleFonts.montserrat(color: Colors.white, fontSize: 20),
                ))
          ],
        ),
      ),
    );
  }

  Widget linput(String placeholder, String label, IconData icon,
      TextEditingController _controller) {
    return Container(
      margin: EdgeInsets.only(top: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Text(
              label,
              style: GoogleFonts.montserrat(
                fontSize: 18,
                color: Colors.grey,
              ),
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            // height: 50,
            width: 343,
            child: TextField(
              controller: _controller,
              decoration: InputDecoration(
                  labelText: placeholder,
                  prefixIcon: Icon(
                    // Icons.phone,
                    icon,
                    size: 18,
                  ),
                  // hintText: "placeholder",
                  hintStyle: GoogleFonts.montserrat(fontSize: 16),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(10)))),
              minLines: 1,
              maxLines: 1,
              style: GoogleFonts.montserrat(
                  color: Colors.black,
                  fontWeight: FontWeight.w400,
                  fontSize: 22),
            ),
          ),
        ],
      ),
    );
  }
}
