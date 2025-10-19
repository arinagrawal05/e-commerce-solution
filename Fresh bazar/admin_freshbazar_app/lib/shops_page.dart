import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:admin_freshbazar_app/Shared/drawer.dart';
import 'package:admin_freshbazar_app/edit_product.dart';
import 'package:admin_freshbazar_app/edit_shops.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShopsPagescreen extends StatefulWidget {
  @override
  _ShopsPagescreenState createState() => _ShopsPagescreenState();
}

class _ShopsPagescreenState extends State<ShopsPagescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text("Edit Shops", style: GoogleFonts.montserrat()),
      ),
      drawer: Customdrawer(),
      // OwnerName
      body: new StreamBuilder(
          stream: FirebaseFirestore.instance.collection("Shops").snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Text(
                'No Data...',
              );
            } else {
              // <DocumentSnapshot> items = snapshot.data.documents;

              return ListView.builder(
                  itemCount: snapshot.data.documents.length,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                            margin: EdgeInsets.only(top: 20),
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(10)),
                            // height: 130,
                            width: 343,
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      color: Colors.red,
                                      borderRadius: BorderRadius.circular(10)),
                                  width: 79,
                                  // height: 108,
                                  child: Image.network(
                                    "https://images.unsplash.com/photo-1503023345310-bd7c1de61c7d?ixid=MXwxMjA3fDB8MHxzZWFyY2h8MXx8aHVtYW58ZW58MHx8MHw%3D&ixlib=rb-1.2.1&w=1000&q=80",

                                    // snapshot.data.documents[index]["FrontSide"],
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(left: 12),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        // width: 150,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              child: Text(
                                                snapshot.data.documents[index]
                                                    ["ShopName"],
                                                style: GoogleFonts.montserrat(
                                                    fontSize: 16),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        margin: EdgeInsets.only(bottom: 3),
                                        child: Text(
                                          snapshot.data.documents[index]
                                              ["District"],
                                          style: GoogleFonts.montserrat(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w600,
                                              color: Color.fromRGBO(
                                                  244, 117, 0, 1)),
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Text(
                                              "Owner : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      180, 180, 180, 1)),
                                            ),
                                            Text(
                                              snapshot.data.documents[index]
                                                  ["OwnerName"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      30, 30, 30, 1)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Text(
                                              "Shop Code : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      180, 180, 180, 1)),
                                            ),
                                            Text(
                                              snapshot.data.documents[index]
                                                  ["ShopCode"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      30, 30, 30, 1)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Text(
                                              "Phone : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      180, 180, 180, 1)),
                                            ),
                                            Text(
                                              snapshot.data.documents[index]
                                                  ["Phone"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      30, 30, 30, 1)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Text(
                                              "Status : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      180, 180, 180, 1)),
                                            ),
                                            Text(
                                              snapshot.data.documents[index]
                                                  ["Status"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      30, 30, 30, 1)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Text(
                                              "Agent Code : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      180, 180, 180, 1)),
                                            ),
                                            Text(
                                              snapshot.data.documents[index]
                                                  ["AgentCode"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      30, 30, 30, 1)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Container(
                                        child: Row(
                                          children: [
                                            Text(
                                              "Address : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      180, 180, 180, 1)),
                                            ),
                                            Text(
                                              "Your Address Will Be ce",
                                              // snapshot.data.documents[index]
                                              //     ["ShopAddress"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 12,
                                                  fontWeight: FontWeight.w400,
                                                  color: Color.fromRGBO(
                                                      30, 30, 30, 1)),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            )),
                        Container(
                            width: MediaQuery.of(context).size.width * 0.30,
                            color: Colors.white,
                            child: FlatButton(
                                color: ColorPalatte.primaryColor,
                                onPressed: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (context) => EditShopsscreen(
                                                docId: snapshot
                                                    .data
                                                    .documents[index]
                                                    .documentID,
                                              )));
                                },
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Icon(
                                      Icons.edit,
                                      size: 22,
                                      color: Colors.white,
                                    ),
                                    SizedBox(
                                      width: 10,
                                    ),
                                    Text(
                                      "Edit",
                                      style: GoogleFonts.montserrat(
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                )))
                      ],
                    );
                  });
            }
          }),
    );
  }
}
