import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:admin_freshbazar_app/Shared/drawer.dart';
import 'package:admin_freshbazar_app/edit_product.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductPagescreen extends StatefulWidget {
  @override
  _ProductPagescreenState createState() => _ProductPagescreenState();
}

class _ProductPagescreenState extends State<ProductPagescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text("Edit Products", style: GoogleFonts.montserrat()),
      ),
      drawer: Customdrawer(),
      body: new StreamBuilder(
          stream: FirebaseFirestore.instance.collection("Products").snapshots(),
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
                    return Container(
                        margin: EdgeInsets.only(top: 10),
                        padding: EdgeInsets.all(8),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10)),
                        height: 130,
                        width: 343,
                        child: Row(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: ColorPalatte.primaryColor,
                                  borderRadius: BorderRadius.circular(10)),
                              width: 79,
                              height: 108,
                              child: Image.network(
                                snapshot.data.documents[index]["imgurl"],
                                fit: BoxFit.cover,
                              ),
                            ),
                            Container(
                              padding: EdgeInsets.only(left: 12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 150,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          child: Text(
                                            snapshot.data.documents[index]
                                                ["name"],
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
                                      snapshot.data.documents[index]["price"],
                                      style: GoogleFonts.montserrat(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              Color.fromRGBO(244, 117, 0, 1)),
                                    ),
                                  ),
                                  Container(
                                    child: Row(
                                      children: [
                                        Text(
                                          "Size  : ",
                                          style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: Color.fromRGBO(
                                                  180, 180, 180, 1)),
                                        ),
                                        Text(
                                          snapshot.data.documents[index]
                                              ["size"],
                                          style: GoogleFonts.montserrat(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                              color: Color.fromRGBO(
                                                  30, 30, 30, 1)),
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Container(
                                  //   width: 120,
                                  //   margin: EdgeInsets.only(top: 17),
                                  //   child: Row(
                                  //     mainAxisAlignment:
                                  //         MainAxisAlignment.spaceEvenly,
                                  //     children: [
                                  //       Container(
                                  //         child: CircleAvatar(
                                  //           maxRadius: 17,
                                  //           backgroundColor: Color.fromRGBO(
                                  //               70, 61, 211, 1),
                                  //           child: Icon(
                                  //             Icons.message,
                                  //             color: Colors.white,
                                  //             size: 16,
                                  //           ),
                                  //         ),
                                  //       ),
                                  //       Container(
                                  //         child: CircleAvatar(
                                  //           maxRadius: 17,
                                  //           backgroundColor: Color.fromRGBO(
                                  //               70, 61, 211, 1),
                                  //           child: Icon(
                                  //             FontAwesomeIcons.whatsapp,
                                  //             color: Colors.white,
                                  //             size: 16,
                                  //           ),
                                  //         ),
                                  //       ),
                                  //       Container(
                                  //         child: CircleAvatar(
                                  //           maxRadius: 17,
                                  //           backgroundColor: Color.fromRGBO(
                                  //               70, 61, 211, 1),
                                  //           child: Icon(
                                  //             FontAwesomeIcons.phoneAlt,
                                  //             color: Colors.white,
                                  //             size: 16,
                                  //           ),
                                  //         ),
                                  //       ),
                                  //     ],
                                  //   ),
                                  // )
                                ],
                              ),
                            ),
                            Container(
                                color: Colors.white,
                                child: FlatButton(
                                    color: ColorPalatte.primaryColor,
                                    onPressed: () {
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  EditProductscreen(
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
                                          size: 20,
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
                        ));
                  });
            }
          }),
    );
  }
}
