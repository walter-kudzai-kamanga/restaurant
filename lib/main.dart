import 'package:arc_sidebar/arc_sidebar.dart';
import 'package:arc_sidebar/components/sidebar_item.dart';
import 'package:flutter/material.dart';
import 'package:grabneat/auth/login.dart';
import 'package:dialogs/dialogs.dart';
import 'package:grabneat/screens/main%20screens/inventory.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Grab and Eats',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Segoe UI',

        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      //  home: const sidebar(),
      home: RoleSelectionScreen(),
    );
  }
}

//side bar
class sidebar extends StatefulWidget {
  const sidebar({super.key});

  @override
  State<sidebar> createState() => _sidebarState();
}

Future<void> showChoiceDialog(BuildContext context) {
  return showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Choice Dialog'),
        content: Text('This is a dialog'),
        actions: [
          TextButton(
            child: Text('Cancel'),
            onPressed: () => Navigator.of(context).pop(),
          ),
          TextButton(
            child: Text('OK'),
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      );
    },
  );
}

class _sidebarState extends State<sidebar> {
  int _currentIndex = 0;
  final List<Widget> _currentScreen = [
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Inventory(),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
  ];
  void onIconPressed(int index) {
    if (index < 0 || index >= _currentScreen.length) return;
    if (_currentIndex == index) return;
    setState(() {
      _currentIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          _currentScreen[_currentIndex],
          ArcSideBar(
            background: Colors.white,
            header: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  Row(
                    children: [
                      SizedBox(width: 100),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.grey.withOpacity(0.5),
                            width: 2.5,
                          ),
                          color: Colors.grey.withOpacity(0.1),
                        ),
                        child: Icon(
                          Icons.person_outlined,
                          size: 20,
                          color: Colors.black,
                        ),
                      ),

                      const SizedBox(width: 20),

                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Walter Kamanga',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Colors.grey[800],
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Administrator',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            body: [
              SideBarItem(
                icon: Icons.dashboard_outlined,
                title: 'Dashboard',
                onTap: () => onIconPressed(0),
              ),
              SideBarItem(
                title: 'Point of Sale',
                icon: Icons.shopping_cart_outlined,
                onTap: () => onIconPressed(1),
              ),
              SideBarItem(
                title: 'Transactions',
                icon: Icons.receipt_outlined,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Analytics',
                icon: Icons.show_chart,
                onTap: () => onIconPressed(3),
              ),
              SideBarItem(
                title: 'Inventory',
                icon: Icons.inventory_2_outlined,
                onTap: () => onIconPressed(4),
              ),
              SideBarItem(
                title: 'Production',
                icon: Icons.business_outlined,
                onTap: () => onIconPressed(5),
              ),
              SideBarItem(
                title: 'Transfers',
                icon: Icons.compare_arrows,
                onTap: () => onIconPressed(6),
              ),
              SideBarItem(
                title: 'Branches',
                icon: Icons.location_city_outlined,
                onTap: () => onIconPressed(7),
              ),

              SideBarItem(
                title: 'Finance',
                icon: Icons.wallet,
                onTap: () => onIconPressed(8),
              ),
              SideBarItem(
                title: 'Users',
                icon: Icons.people_outline,
                onTap: () => onIconPressed(9),
              ),
              SideBarItem(
                title: 'Transaction Logs',
                icon: Icons.desktop_windows_outlined,
                onTap: () => onIconPressed(10),
              ),
              SideBarItem(
                title: 'settings',
                icon: Icons.settings_outlined,
                onTap: () => onIconPressed(11),
              ),
            ],

            footer: Column(
              children: [
                ListTile(
                  title: Text(
                    "",
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 17),
                  ),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () async {
                    final result = await showDialog(
                      context: context,
                      barrierColor: Colors.black54,
                      builder: (context) => MessageDialog(
                        dialogBackgroundColor: Colors.white,
                        buttonOkColor: Colors.red,
                        title: 'Logout',
                        titleColor: Colors.black,
                        message: 'Are you sure you want to logout?',
                        messageColor: Colors.black,
                        buttonOkText: 'Continue',

                        dialogRadius: 15.0,
                        buttonRadius: 18.0,
                        iconButtonOk: Icon(Icons.logout),
                        buttonOkOnPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Logout success'),
                              backgroundColor: Colors.green.shade600,
                            ),
                          );
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => RoleSelectionScreen(),
                            ),
                          );
                        },
                      ),
                    );
                  },
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.logout, color: Colors.red, size: 20),
                      const SizedBox(width: 6),
                      const Text(
                        'Log out',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.red, fontSize: 15),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
