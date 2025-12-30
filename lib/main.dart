import 'package:arc_sidebar/arc_sidebar.dart';
import 'package:arc_sidebar/components/sidebar_item.dart';
import 'package:flutter/material.dart';
import 'package:grabneat/auth/login.dart';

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

class _sidebarState extends State<sidebar> {
  int _currentIndex = 0;
  final List<Widget> _currentScreen = [
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
    Container(color: Colors.white, width: 500, height: 1000),
  ];
  void onIconPressed(int index) async {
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
                  Image.asset(
                    'assets/images/logo.png',
                    width: 100,
                    height: 100,
                  ),
                ],
              ),
            ),

            body: [
              SideBarItem(
                icon: Icons.play_arrow_outlined,
                title: 'Dashboard',
                onTap: () => onIconPressed(0),
              ),
              SideBarItem(
                title: 'Point of Sale',
                icon: Icons.movie_outlined,
                onTap: () => onIconPressed(1),
              ),
              SideBarItem(
                title: 'Transactions',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Analytics',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Inventory',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Production',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Transfers',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Branches',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),

              SideBarItem(
                title: 'Finance',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Users',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'Transaction Logs',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
              SideBarItem(
                title: 'settings',
                icon: Icons.card_giftcard,
                onTap: () => onIconPressed(2),
              ),
            ],

            footer: Column(
              children: [
                ListTile(
                  title: Text(
                    "",
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 17),
                  ),

                  //   leading: Icon(Icons.lightbulb_outline, size: 30),
                ),
                const SizedBox(height: 20),
                TextButton(
                  onPressed: () {},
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
