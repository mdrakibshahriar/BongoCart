import 'package:bongocart/feature/category/cubit/cate_cubit.dart';
import 'package:bongocart/feature/category/cate_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:bongocart/core/common/widgets/loader.dart';
import 'package:bongocart/core/utils/image_viewer.dart';
import 'package:bongocart/core/utils/show_snackbar.dart';
import 'package:bongocart/feature/cart/presentation/bloc/cart_bloc.dart';
import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:bongocart/feature/product/presentation/widgets/custom_button.dart';
import 'package:bongocart/feature/product/presentation/widgets/product_details_page.dart';

class ProductsPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => ProductsPage());
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollController.hasClients ||
        _scrollController.position.extentAfter > 300) {
      return;
    }

    final state = context.read<ProductsBloc>().state;
    if (state is ProductLoaded &&
        state.hasMore &&
        !state.isLoadingMore &&
        state.loadMoreError == null) {
      context.read<ProductsBloc>().add(const LoadMoreProductsEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const Loader();
          } else if (state is ProductError) {
            return Center(child: Text('Error: ${state.message}'));
          } else if (state is ProductLoaded) {
            return RefreshIndicator(
              onRefresh: () async {
                final categoryState = context.read<CateCubit>().state;
                context.read<ProductsBloc>().add(
                  FetchProductEvent(
                    category: categoryState is CateLoaded
                        ? categoryState.selectedCate
                        : null,
                  ),
                );
              },
              child: ListView(
                controller: _scrollController,
                physics: const AlwaysScrollableScrollPhysics(),
                padding: EdgeInsets.all(16.r),
                children: [
                  Container(
                    height: 160,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      gradient: const LinearGradient(
                        colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    padding: EdgeInsets.all(10.r),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'FLAGSHIP AUDIO 2026',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.2,
                          ),
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          'Next-Gen Noise\nCancellation',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w800,
                            height: 1.1,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        CustomButton(
                          onTap: () {},
                          buttonColor: Colors.white,
                          buttonText: "Shop Now",
                          textColor: Color(0xFF4F46E5),
                          buttonWidth: 100.w,
                          buttonHeight: 36.h,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'CATEGORIES',
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.1,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  SizedBox(
                    height: 38.h,
                    child: BlocBuilder<CateCubit, CateState>(
                      builder: (context, cateState) {
                        final categories = cateState is CateLoaded
                            ? cateState.cates
                            : const <CateModel>[];
                        final selectedCategory = cateState is CateLoaded
                            ? cateState.selectedCate
                            : null;
                        final isLoading =
                            cateState is CateInitial ||
                            cateState is CateLoading;
                        final errorMessage = cateState is CateError
                            ? cateState.message
                            : null;

                        return ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount:
                              categories.length +
                              1 +
                              (isLoading || errorMessage != null ? 1 : 0),
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return _buildCategoryChip(
                                'All',
                                selectedCategory == null,
                                () {
                                  context.read<CateCubit>().selectedCate(null);
                                  context.read<ProductsBloc>().add(
                                    const FetchProductEvent(),
                                  );
                                },
                              );
                            }

                            final categoryIndex = index - 1;
                            if (categoryIndex < categories.length) {
                              final category = categories[categoryIndex];
                              final isSelected =
                                  selectedCategory == category.name;
                              return _buildCategoryChip(
                                category.name,
                                isSelected,
                                () {
                                  final activeCategory = isSelected
                                      ? null
                                      : category.name;
                                  context.read<CateCubit>().selectedCate(
                                    activeCategory,
                                  );
                                  context.read<ProductsBloc>().add(
                                    FetchProductEvent(category: activeCategory),
                                  );
                                },
                              );
                            }

                            if (isLoading) {
                              return const SizedBox(
                                width: 32,
                                child: Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              );
                            }
                            return Center(
                              child: Text(
                                'Categories unavailable: $errorMessage',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            );
                          },
                          separatorBuilder: (_, _) => const SizedBox(width: 8),
                        );
                      },
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'FEATURED GEAR',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                          color: Colors.grey,
                        ),
                      ),
                      Text(
                        '${state.products.length} items',
                        style: TextStyle(fontSize: 12.sp, color: Colors.grey),
                      ),
                      SizedBox(height: 12.h),
                    ],
                  ),
                  if (state.products.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: Text('No products found')),
                    )
                  else
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.72,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                      itemCount: state.products.length,
                      itemBuilder: (context, index) {
                        final product = state.products[index];

                        return Container(
                          decoration: BoxDecoration(
                            color: Theme.of(context).cardColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.black12),
                          ),
                          padding: EdgeInsets.all(10.r),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      ProductDetailsPage.route(product),
                                    );
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: Colors.black26,
                                    ),
                                    child: ImageViewer(
                                      imageUrl: product.imageUrl,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                product.brand.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 10,
                                  color: Color(0xFF6366F1),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                product.productName,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 12,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Divider(),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    '${product.price.toStringAsFixed(0)} TK',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                    ),
                                  ),
                                  IconButton.filled(
                                    iconSize: 16,
                                    style: IconButton.styleFrom(
                                      backgroundColor: const Color(0xFF6366F1),
                                    ),
                                    icon: const Icon(Icons.add),
                                    onPressed: () {
                                      context.read<CartBloc>().add(
                                        AddToCartEvent(product: product),
                                      );
                                      showSnackbar(
                                        '${product.productName} added to cart',
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  if (state.isLoadingMore)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 20.h),
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  else if (state.loadMoreError != null)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      child: Column(
                        children: [
                          Text(
                            'Could not load more products: '
                            '${state.loadMoreError}',
                            textAlign: TextAlign.center,
                          ),
                          TextButton(
                            onPressed: () {
                              context.read<ProductsBloc>().add(
                                const LoadMoreProductsEvent(),
                              );
                            },
                            child: const Text('Retry'),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildCategoryChip(String label, bool selected, VoidCallback onTap) {
    return Padding(
      padding: EdgeInsets.only(right: 8.w),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: const Color(0xFF6366F1),
        labelStyle: TextStyle(
          color: selected ? Colors.white : Colors.grey,
          fontSize: 12.sp,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}
