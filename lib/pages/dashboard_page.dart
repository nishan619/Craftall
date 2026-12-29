import 'package:craft_all/pages/bottom_pages/cart_page.dart';
import 'package:craft_all/pages/bottom_pages/explore_page.dart';
import 'package:craft_all/pages/bottom_pages/home_page.dart';
import 'package:craft_all/pages/bottom_pages/profile_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  List<Widget> lstBottomPage = [
    HomePage(),
    ExplorePage(),
    CartPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3E9),

      appBar: AppBar(
        title: const Text(
          "Craftall",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF264D3B),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
      ),

      body: lstBottomPage[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_filled),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart_outlined),
            label: "Cart",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
        backgroundColor: const Color(0xFF264D3B),
        selectedItemColor: Colors.white,
        unselectedItemColor: const Color(0xFFB4C8B8),
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}