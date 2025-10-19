import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:admin_freshbazar_app/Shared/drawer.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderItemsscreen extends StatefulWidget {
  int orderid;
  OrderItemsscreen({this.orderid});

  @override
  _OrderItemsscreenState createState() => _OrderItemsscreenState();
}

class _OrderItemsscreenState extends State<OrderItemsscreen> {
  String hello = "sd";

  @override
  void initState() {
    // TODO: implement initState
    // getid();
  }

  getid() {
    FirebaseFirestore.instance
        .collection("orders")
        .where("order_id", isEqualTo: widget.orderid)
        .get()
        .then((name) => {
              setState(() {
                // name = name["name"];
              })
            });
    super.initState();
  }

  String name = "loading";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text("View Order Page ", style: GoogleFonts.montserrat()),
      ),
      // drawer: Customdrawer(),
      body: new StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection("order_items")
              .where("order_id", isEqualTo: widget.orderid)
              .snapshots(),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return Text(
                'No Items in your cart...',
              );
            } else {
              // <DocumentSnapshot> items = snapshot.data.documents;
              if (snapshot.data.documents.length > 0) {
                return ListView.builder(
                    itemCount: snapshot.data.documents.length,
                    itemBuilder: (context, index) {
                      return Container(
                          margin: EdgeInsets.only(top: 20),
                          padding: EdgeInsets.all(8),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10)),
                          // height: 150,
                          // width: double.infinity,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: EdgeInsets.only(left: 12),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      // width: 180,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text(
                                              "Product Name : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["product_name"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      // width: 180,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text(
                                              "Price :",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["product_price"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      // width: 180,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text(
                                              "Size : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot
                                                  .data
                                                  .documents[index]
                                                      ["product_size"]
                                                  .toString(),
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                height: 100,
                                width: 100,
                                child: Image.network(
                                  snapshot.data.documents[index]
                                      ["product_imgurl"],
                                ),
                              ),
                            ],
                          ));
                    });
              } else {
                return Container(
                  child: Image.network(
                      "https://cdn.syncfusion.com/content/images/LandingPages/xamarinuikit/cart-empty-template.jpg"),
                );
              }
            }
          }),
    );
  }
}
