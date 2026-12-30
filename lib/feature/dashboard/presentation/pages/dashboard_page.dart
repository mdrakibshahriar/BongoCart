import 'package:bongocart/feature/auth/presentation/bloc/auth_bloc.dart';
import 'package:bongocart/feature/dashboard/presentation/widgets/brands.dart';
import 'package:bongocart/feature/dashboard/presentation/widgets/categories.dart';
import 'package:bongocart/feature/dashboard/presentation/widgets/dashboard.dart';
import 'package:bongocart/feature/dashboard/presentation/widgets/product_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:line_icons/line_icons.dart';
import 'package:sidebarx/sidebarx.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIdx = 0;
  final List<Widget> pages = const [
    Dashboard(),
    ProductsListPage(),
    BrandsPage(),
    CategoryPage(),
  ];
  final controller = SidebarXController(selectedIndex: 0, extended: true);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        actions: [
          IconButton.filledTonal(
            onPressed: () {
              context.read<AuthBloc>().add(LogoutRequestEvent());
            },
            icon: Icon(LineIcons.alternateSignOut, color: colorScheme.error),
          ),
        ],
      ),
      drawer: Drawer(
        width: 240,
        child: SidebarX(
          controller: controller,
          showToggleButton: false,
          extendedTheme: const SidebarXTheme(
            width: 240,
            margin: EdgeInsets.all(10),
            textStyle: TextStyle(color: Colors.black, fontSize: 16),
            selectedTextStyle: TextStyle(
              color: Colors.blue,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            itemTextPadding: EdgeInsets.only(left: 16),
            selectedItemTextPadding: EdgeInsets.only(left: 16),
          ),
          theme: SidebarXTheme(
            margin: const EdgeInsets.all(10),
            textStyle: const TextStyle(color: Colors.black),
            selectedTextStyle: const TextStyle(color: Colors.blue),
            itemTextPadding: const EdgeInsets.only(left: 16),
            selectedItemTextPadding: const EdgeInsets.only(left: 16),
          ),
          items: [
            SidebarXItem(
              icon: LineIcons.home,
              label: "Home",
              onTap: () {
                setState(() {
                  selectedIdx = 0;
                });
                Navigator.pop(context);
              },
            ),
            SidebarXItem(
              icon: LineIcons.productHunt,
              label: "Product",
              onTap: () {
                setState(() {
                  selectedIdx = 1;
                });
                Navigator.pop(context);
              },
            ),
            SidebarXItem(
              icon: LineIcons.caretDown,
              label: "Brands",
              onTap: () {
                setState(() {
                  selectedIdx = 2;
                });
                Navigator.pop(context);
              },
            ),
            SidebarXItem(
              icon: LineIcons.caretDown,
              label: "Categories",
              onTap: () {
                setState(() {
                  selectedIdx = 3;
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: IndexedStack(index: selectedIdx, children: pages),
    );
  }
}
