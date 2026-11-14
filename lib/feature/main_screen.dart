import 'package:bongocart/feature/product/presentation/pages/explore_page.dart';
import 'package:bongocart/feature/product/presentation/pages/products_page.dart';
import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => MainScreen());
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIdx = 0;
  final List<Widget> _pages = [
    ProductsPage(),
    ExplorePage(),
    Center(child: Container(child: Text("Cart"))),
    Center(child: Container(child: Text("Orders"))),
    Center(child: Container(child: Text("Profile"))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Hello")),

      body: IndexedStack(index: _currentIdx, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIdx,
        onDestinationSelected: (value) {
          setState(() {
            _currentIdx = value;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Shop',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping),
            label: 'Orders',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
