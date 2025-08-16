
import 'package:flutter/material.dart';

class MainDrawer extends StatefulWidget {
  const MainDrawer({super.key});

  @override
  State<MainDrawer> createState() => _MainDrawerState();
}

class _MainDrawerState extends State<MainDrawer> {

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const UserAccountsDrawerHeader(
            accountName: Text('John Doe'),
            accountEmail: Text('johndoe@example.com'),
            currentAccountPicture: CircleAvatar(
              backgroundImage: AssetImage('images/profile.png'),
            ),
            decoration: BoxDecoration(
              color: Color(0XFF16085c),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home, color: Color(0XFF16085c)),
            title: const Text('Home',style: TextStyle(fontSize: 18),),
            onTap: () {
              Navigator.pop(context);
              // Navigate to Home screen
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart, color: Color(0XFF16085c)),
            title: const Text('Purchases',style: TextStyle(fontSize: 18),),
            onTap: () {
              //Navigator.pushNamed(context, ConstructionAdminRoutes.purchaseRoute);
              // Navigate to Purchases screen
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory, color: Color(0XFF16085c)),
            title: const Text('Site Stocks',style: TextStyle(fontSize: 18),),
            onTap: () {
             // Navigator.pushNamed(context, ConstructionAdminRoutes.siteStocksRoute);
              // Navigate to Site Stocks screen
            },
          ),
          ListTile(
            leading: const Icon(Icons.account_balance_sharp, color: Color(0XFF16085c)),
            title: const Text('Accounts',style: TextStyle(fontSize: 18),),
            onTap: () {
              //Navigator.pushNamed(context, FmsRoutes.pettyCashRoute);
            },
          ),
        ],
      ),
    );
  }
}
