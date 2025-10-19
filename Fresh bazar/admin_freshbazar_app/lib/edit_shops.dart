import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class EditShopsscreen extends StatefulWidget {
  String docId;
  EditShopsscreen({this.docId});

  @override
  _EditShopsscreenState createState() => _EditShopsscreenState();
  // TextEditingController _price = TextEditingController();
}

class _EditShopsscreenState extends State<EditShopsscreen> {
  void initState() {
    // TODO: implement initState
    getShopsData();
    super.initState();
  }

  TextEditingController _shopname = TextEditingController();
  TextEditingController _owner = TextEditingController();
  TextEditingController _shopcode = TextEditingController();
  TextEditingController _phone = TextEditingController();
  TextEditingController _district = TextEditingController();
  TextEditingController _status = TextEditingController();
  TextEditingController _agentcode = TextEditingController();

  String name = "loading";

  getShopsData() {
    FirebaseFirestore.instance
        .collection("Shops")
        .doc(widget.docId)
        .get()
        .then((docu) => {
              setState(() {
                _shopname.text = docu["ShopName"];
                _shopcode.text = docu["ShopCode"];
                _agentcode.text = docu["AgentCode"];
                _phone.text = docu["Phone"];
                _district.text = docu["District"];
                _status.text = docu["Status"];
                _owner.text = docu["OwnerName"];

                // _name.text = docu["ShopName"];
              })
            });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text(
          name,
          style: GoogleFonts.montserrat(),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            linput("Shop Name", "Enter Your Shop name",
                Icons.perm_identity_outlined, _shopname),
            linput("Owner Name", "Enter Your Owner name",
                Icons.perm_identity_outlined, _owner),
            linput("Agent Code", "Enter Your Agent Code",
                Icons.perm_identity_outlined, _agentcode),
            linput("District", "Enter Your District",
                Icons.perm_identity_outlined, _district),
            linput("Shop Code", "Enter Your Shop Code",
                Icons.perm_identity_outlined, _shopcode),
            linput("Status", "Enter Your Current Status",
                Icons.perm_identity_outlined, _status),
            linput("Phone no.", "Enter Your Phone Number",
                Icons.perm_identity_outlined, _phone),
            FlatButton(
                color: ColorPalatte.primaryColor,
                onPressed: () {
                  Navigator.pop(context);
                  FirebaseFirestore.instance
                      .collection("Shops")
                      .doc(widget.docId)
                      .update({
                    "ShopName": _shopname.text,
                    "ShopCode": _shopcode.text,
                    "OwnerName": _owner.text,
                    "District": _district.text,
                    "Phone": _phone.text,
                    "Status": _status.text,
                    "AgentCode": _agentcode.text,
                  });
                },
                child: Text(
                  "Update",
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
