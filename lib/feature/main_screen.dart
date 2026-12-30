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
import 'package:google_nav_bar/google_nav_bar.dart';
import 'package:line_icons/line_icons.dart';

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
    final colorScheme = Theme.of(context).colorScheme;
    final cartItem = context.select((CartBloc bloc) => bloc.state.items.length);
    final isCartSelected = _currentIdx == 2;
    return Scaffold(
      appBar: AppBar(title: Text("BongoCart")),

      body: IndexedStack(index: _currentIdx, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: colorScheme.surface,
          boxShadow: [
            BoxShadow(
              blurRadius: 20.r,
              color: colorScheme.shadow.withAlpha(30),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 2.h),
            child: GNav(
              hoverColor: colorScheme.secondary,
              gap: 8.w,
              activeColor: colorScheme.secondary,
              iconSize: 22.r,
              padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.h),
              duration: Duration(milliseconds: 300),
              tabBackgroundColor: colorScheme.surfaceDim.withAlpha(200),
              color: colorScheme.primary.withAlpha(150),
              selectedIndex: _currentIdx,
              onTabChange: (index) {
                setState(() {
                  _currentIdx = index;
                });
              },
              tabs: [
                GButton(icon: LineIcons.home, text: "Home"),
                GButton(icon: LineIcons.safari, text: "Explore"),
                GButton(
                  leading: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Icon(
                        LineIcons.shoppingCart,
                        color: isCartSelected
                            ? colorScheme.secondary
                            : colorScheme.primary.withAlpha(150),
                      ),
                      if (cartItem > 0)
                        Positioned(
                          right: -6.w,
                          top: -6.h,

                          child: Container(
                            padding: EdgeInsets.all(4.r),
                            decoration: BoxDecoration(
                              color: colorScheme.secondary,
                              shape: BoxShape.circle,
                            ),
                            constraints: BoxConstraints(
                              minHeight: 14.h,
                              minWidth: 14.w,
                            ),
                            child: Text(
                              "$cartItem",
                              style: Theme.of(context).textTheme.labelSmall!
                                  .copyWith(color: colorScheme.onPrimary),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        ),
                    ],
                  ),
                  icon: LineIcons.shoppingCart,
                  text: "Cart",
                ),
                GButton(icon: LineIcons.shoppingBag, text: "Order"),
                GButton(icon: LineIcons.user, text: "Profile"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
