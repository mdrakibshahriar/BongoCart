import 'package:bongocart/feature/cart/presentation/bloc/cart_bloc.dart';
import 'package:bongocart/feature/cart/presentation/pages/cart_page.dart';
import 'package:bongocart/feature/product/presentation/pages/explore_page.dart';
import 'package:bongocart/feature/product/presentation/pages/products_page.dart';
import 'package:bongocart/feature/profile/presentation/pages/profile_page.dart';
import 'package:bongocart/feature/order/presentation/pages/order_page.dart';
import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/order/presentation/bloc/order_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MainScreen extends StatefulWidget {
  static final GlobalKey<MainScreenState> stateKey =
      GlobalKey<MainScreenState>();

  static void switchToOrders(BuildContext context) {
    stateKey.currentState?.showOrders();
  }

  static Route<void> route() =>
      MaterialPageRoute(builder: (context) => MainScreen(key: stateKey));
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => MainScreenState();
}

class MainScreenState extends State<MainScreen> {
  int _currentIdx = 0;
  final List<Widget> _pages = [
    ProductsPage(),
    ExplorePage(),
    CartPage(),
    const OrderPage(),
    ProfilePage(),
  ];

  void showOrders() {
    if (!mounted) return;
    setState(() => _currentIdx = 3);
    final authState = context.read<AuthBloc>().state;
    if (authState is Authenticated) {
      context.read<OrderBloc>().add(
        FetchOrdersEvent(email: authState.user.email),
      );
    }
  }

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
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront),
            label: 'Shop',
          ),
          const NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              return Stack(
                children: [
                  NavigationDestination(
                    icon: Icon(Icons.shopping_bag_outlined),
                    selectedIcon: Icon(Icons.shopping_bag),
                    label: 'Cart',
                  ),
                  if (state.items.isNotEmpty)
                    Positioned(
                      top: 6.h,
                      left: 18.w,
                      child: Container(
                        padding: EdgeInsets.all(4.r),
                        decoration: BoxDecoration(
                          color: Colors.blueAccent,
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          "${state.items.length}",
                          style: TextStyle(fontSize: 14, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              );
            },
          ),
          const NavigationDestination(
            icon: Icon(Icons.local_shipping_outlined),
            selectedIcon: Icon(Icons.local_shipping),
            label: 'Orders',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
