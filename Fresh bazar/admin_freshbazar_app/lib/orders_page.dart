import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:admin_freshbazar_app/Shared/drawer.dart';
import 'package:admin_freshbazar_app/order_items.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class OrderPagescreen extends StatefulWidget {
  @override
  _OrderPagescreenState createState() => _OrderPagescreenState();
}

class _OrderPagescreenState extends State<OrderPagescreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorPalatte.primaryColor,
        title: Text("Your Orders", style: GoogleFonts.montserrat()),
      ),
      drawer: Customdrawer(),
      body: new StreamBuilder(
          stream: FirebaseFirestore.instance.collection("orders").snapshots(),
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
                                              "Phone No. : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["mobile_number"],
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
                                              "Order Id : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data
                                                  .documents[index]["order_id"]
                                                  .toString(),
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
                                              "Order Amount : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot
                                                      .data
                                                      .documents[index]
                                                          ["amount"]
                                                      .toString() +
                                                  " Rs",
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
                                              "Order Items : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot
                                                  .data
                                                  .documents[index]
                                                      ["item_count"]
                                                  .toString(),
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
                                              "Address 1 :",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["Address_1"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      // width: 150,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text(
                                              "Address 2 :",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["Address_2"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text(
                                              "Landmark  :",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["landmark"],
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      // width: 150,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            child: Text(
                                              "City  : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["city"],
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
                                              "Payment : ",
                                              style: GoogleFonts.montserrat(
                                                  fontSize: 16),
                                            ),
                                          ),
                                          Container(
                                            child: Text(
                                              snapshot.data.documents[index]
                                                  ["payment_mode"],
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
                                child: RaisedButton(
                                  color: ColorPalatte.primaryColor,
                                  onPressed: () {
                                    Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                            builder: (context) =>
                                                OrderItemsscreen(
                                                  orderid: snapshot
                                                          .data.documents[index]
                                                      ["order_id"],
                                                )));
                                  },
                                  child: Text(
                                    "View Order",
                                    style: GoogleFonts.montserrat(
                                        color: Colors.white),
                                  ),
                                ),
                              )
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
