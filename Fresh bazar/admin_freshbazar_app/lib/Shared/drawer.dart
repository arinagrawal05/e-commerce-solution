import 'package:admin_freshbazar_app/Shared/colors.dart';
import 'package:admin_freshbazar_app/add_products.dart';
import 'package:admin_freshbazar_app/main.dart';
import 'package:admin_freshbazar_app/orders_page.dart';
import 'package:admin_freshbazar_app/product_page.dart';
import 'package:admin_freshbazar_app/shops_page.dart';
import 'package:admin_freshbazar_app/user_page.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Customdrawer extends StatefulWidget {
  @override
  _CustomdrawerState createState() => _CustomdrawerState();
}

class _CustomdrawerState extends State<Customdrawer> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              color: ColorPalatte.primaryColor,
            ),
            // arrowColor: Colors.amber,
            accountName: Text("Jhon Doe"),
            accountEmail: Text("jhondoe@example"),
            currentAccountPicture: CircleAvatar(
              backgroundColor: Color.fromRGBO(173, 240, 209, 1),
              child: Text(
                "JD",
                style: GoogleFonts.aBeeZee(
                  color: Color.fromRGBO(0, 32, 63, 1),
                  fontWeight: FontWeight.w300,
                ),
              ),
            ),
          ),
          // ListTile(
          //   title: Text(
          //     "Users",
          //     style: GoogleFonts.aBeeZee(fontSize: 22),
          //   ),
          //   leading: Icon(
          //     Icons.person,
          //     size: 30,
          //   ),
          //   onTap: () {
          //     Navigator.pushReplacement(context,
          //         MaterialPageRoute(builder: (context) => Userscreen()));
          //   },
          // ),
          ListTile(
            title: Text(
              "Products",
              style: GoogleFonts.aBeeZee(fontSize: 22),
            ),
            leading: Icon(
              Icons.shopping_bag_sharp,
              size: 30,
            ),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ProductPagescreen()));
            },
          ),

          ListTile(
            title: Text(
              "Add Products",
              style: GoogleFonts.aBeeZee(fontSize: 22),
            ),
            leading: Icon(
              Icons.shopping_bag,
              size: 30,
            ),
            onTap: () {
              Navigator.push(context,
                  MaterialPageRoute(builder: (context) => AddProductscreen()));
            },
          ),

          ListTile(
            title: Text(
              "Agents",
              style: GoogleFonts.aBeeZee(fontSize: 22),
            ),
            leading: Icon(
              Icons.verified_user,
              size: 30,
            ),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ShopsPagescreen()));
            },
          ),
          ListTile(
            title: Text(
              "Shops",
              style: GoogleFonts.aBeeZee(fontSize: 22),
            ),
            leading: Icon(
              Icons.add_business,
              size: 30,
            ),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => ShopsPagescreen()));
            },
          ),
          ListTile(
            title: Text(
              "Orders",
              style: GoogleFonts.aBeeZee(fontSize: 22),
            ),
            leading: Icon(
              Icons.shopping_cart,
              size: 30,
            ),
            onTap: () {
              Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) => OrderPagescreen()));
            },
          ),
        ],
      ),
    );
  }
}
