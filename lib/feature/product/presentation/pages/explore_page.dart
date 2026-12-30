import 'package:bongocart/core/common/widgets/loader.dart';
import 'package:bongocart/core/utils/image_viewer.dart';
import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:bongocart/feature/product/presentation/widgets/product_details_page.dart';
import 'package:bongocart/feature/product/presentation/widgets/search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExplorePage extends StatefulWidget {
  const ExplorePage({super.key});

  @override
  State<ExplorePage> createState() => _ExplorePageState();
}

class _ExplorePageState extends State<ExplorePage> {
  final TextEditingController searchController = .new();
  bool _hasSearchQuery = false;

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.r),
      child: Column(
        children: [
          CustomSearchBar(
            searchController: searchController,
            onChanged: (value) {
              setState(() => _hasSearchQuery = value.trim().isNotEmpty);
              context.read<ProductsBloc>().add(
                SearchProductEvent(query: value),
              );
            },
          ),
          SizedBox(height: 10.h),
          Expanded(
            child: BlocBuilder<ProductsBloc, ProductsState>(
              builder: (context, state) {
                if (!_hasSearchQuery) {
                  return const Center(child: Text('Search for a product'));
                }
                if (state is ProductLoading) {
                  return const Loader();
                } else if (state is ProductError) {
                  return Center(child: Text("Error : ${state.message}"));
                } else if (state is ProductLoaded) {
                  return ListView.builder(
                    itemCount: state.products.length,
                    itemBuilder: (context, index) {
                      final product = state.products[index];
                      return Card(
                        child: ListTile(
                          onTap: () {
                            Navigator.push(
                              context,
                              ProductDetailsPage.route(product),
                            );
                          },
                          leading: SizedBox(
                            height: 60.h,
                            width: 70.w,
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(6.r),
                              child: ImageViewer(imageUrl: product.imageUrl),
                            ),
                          ),
                          title: Text(product.productName),
                          subtitle: Text(
                            product.description,
                            overflow: TextOverflow.ellipsis,
                          ),
                          trailing: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Price: ${product.price} TK"),
                              Text("In-Stock: ${product.availableQuantity}"),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }
}
