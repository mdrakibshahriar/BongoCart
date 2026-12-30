import 'package:bongocart/core/utils/avatar_image.dart';
import 'package:bongocart/core/widgets/add_item_dialog.dart';
import 'package:bongocart/core/widgets/item_action_dialog.dart';
import 'package:bongocart/feature/category/cubit/cate_cubit.dart';
import 'package:bongocart/feature/product/data/models/product_model.dart';
import 'package:bongocart/feature/product/presentation/widgets/product_skeleton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:bongocart/feature/product/presentation/bloc/products_bloc.dart';
import 'package:line_icons/line_icons.dart';

class ProductsListPage extends StatefulWidget {
  static route() => MaterialPageRoute(builder: (context) => ProductsListPage());
  const ProductsListPage({super.key});

  @override
  State<ProductsListPage> createState() => _ProductsListPageState();
}

class _ProductsListPageState extends State<ProductsListPage> {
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
    final theme = Theme.of(context);
    final coloScheme = theme.colorScheme;
    return Scaffold(
      body: BlocBuilder<ProductsBloc, ProductsState>(
        builder: (context, state) {
          if (state is ProductLoading) {
            return const ProductSkeleton();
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
                  if (state.products.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 24),
                      child: Center(child: Text('No products found')),
                    )
                  else
                    ListView.separated(
                      itemCount: state.products.length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        final product = state.products[index];
                        return Card(
                          elevation: 2,
                          margin: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(12.w),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Top Section: Image + Info + Admin Actions
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // 1. Product Image
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(8.r),
                                      child: SizedBox(
                                        width: 75.w,
                                        height: 75
                                            .w, // Kept .w so the image stays a 1:1 square
                                        child: AvatarImage(
                                          imageUrl: product.imageUrl,
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12.w),

                                    // 2. Product Details
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          // Title & Edit/Delete Action Row
                                          Row(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  product.productName ??
                                                      "Unnamed Product",
                                                  style: TextStyle(
                                                    fontSize: 16.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                  maxLines: 2,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ),
                                              SizedBox(width: 4.w),
                                              // Edit Button
                                              InkWell(
                                                onTap: () {
                                                  // TODO: Navigate to edit product screen
                                                },
                                                borderRadius:
                                                    BorderRadius.circular(6.r),
                                                child: Padding(
                                                  padding: EdgeInsets.all(4.w),
                                                  child: Icon(
                                                    Icons.edit_outlined,
                                                    size: 20.sp,
                                                    color: Colors.blue.shade700,
                                                  ),
                                                ),
                                              ),
                                              // Delete Button
                                              InkWell(
                                                onTap: () {
                                                  // TODO: Call delete product dialog/API
                                                },
                                                borderRadius:
                                                    BorderRadius.circular(6.r),
                                                child: Padding(
                                                  padding: EdgeInsets.all(4.w),
                                                  child: Icon(
                                                    Icons.delete_outline,
                                                    size: 20.sp,
                                                    color: Colors.red.shade700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 2.h),

                                          // Brand • Category
                                          Text(
                                            "${product.brand ?? 'No Brand'} • ${product.category ?? 'Uncategorized'}",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.grey.shade600,
                                            ),
                                          ),
                                          SizedBox(height: 4.h),

                                          // Description Preview (2 lines max)
                                          if (product.description != null &&
                                              product
                                                  .description!
                                                  .isNotEmpty) ...[
                                            Text(
                                              product.description!,
                                              style: TextStyle(
                                                fontSize: 12.sp,
                                                color: Colors.grey.shade700,
                                              ),
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                            SizedBox(height: 6.h),
                                          ],

                                          // Rating & Sales Row
                                          Row(
                                            children: [
                                              Icon(
                                                Icons.star,
                                                color: Colors.amber,
                                                size: 15.sp,
                                              ),
                                              SizedBox(width: 4.w),
                                              Text(
                                                "${(product.averageRating ?? 0).toStringAsFixed(1)} (${product.ratingsQuantity ?? 0})",
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                              SizedBox(width: 10.w),
                                              Text(
                                                "${product.sales ?? 0} sold",
                                                style: TextStyle(
                                                  fontSize: 12.sp,
                                                  color: Colors.grey.shade600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),

                                Divider(height: 16.h),

                                // Bottom Bar: Price & Stock Status
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Current Price & Old Price
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.baseline,
                                      textBaseline: TextBaseline.alphabetic,
                                      children: [
                                        Text(
                                          "৳${product.price ?? 0}",
                                          style: TextStyle(
                                            fontSize: 16.sp,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.green,
                                          ),
                                        ),
                                        if ((product.oldPrice ?? 0) >
                                            (product.price ?? 0)) ...[
                                          SizedBox(width: 6.w),
                                          Text(
                                            "৳${product.oldPrice}",
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              color: Colors.grey,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),

                                    // Stock Status Badge (using .withAlpha)
                                    Container(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.w,
                                        vertical: 3.h,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            (product.availableQuantity ?? 0) > 0
                                            ? Colors.blue.withAlpha(26)
                                            : Colors.red.withAlpha(26),
                                        borderRadius: BorderRadius.circular(
                                          6.r,
                                        ),
                                      ),
                                      child: Text(
                                        (product.availableQuantity ?? 0) > 0
                                            ? "Stock: ${product.availableQuantity}"
                                            : "Out of stock",
                                        style: TextStyle(
                                          fontSize: 11.sp,
                                          fontWeight: FontWeight.w600,
                                          color:
                                              (product.availableQuantity ?? 0) >
                                                  0
                                              ? Colors.blue.shade700
                                              : Colors.red.shade700,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                      separatorBuilder: (_, _) => const SizedBox(width: 8),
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
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        child: Icon(LineIcons.plus),
      ),
    );
  }

  Future<void> _onProductTap(ProductModel product) async {
    final action = await showItemActionDialog(
      context,
      itemName: product.productName,
    );

    if (!mounted || action == null) return;

    switch (action) {
      case ItemAction.edit:
        await _editProduct(product);
        break;

      case ItemAction.delete:
        await _deleteProduct(product);
        break;
    }
  }

  Future<void> _editProduct(ProductModel product) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (_) => AddItemDialog(
        title: 'Edit Brand',
        submitText: 'Update Brand',
        initialValues: {
          'name': product.productName,
          'imageUrl': product.imageUrl ?? '',
        },
        fields: const [
          AddItemField(key: 'name', label: 'Brand Name', required: true),
          AddItemField(
            key: 'imageUrl',
            label: 'Image URL',
            keyboardType: TextInputType.url,
          ),
        ],
      ),
    );

    if (result == null || !mounted) return;

    context.read<ProductsBloc>().add(UpdateProduct(product: product));
  }

  Future<void> _deleteProduct(ProductModel product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Delete Brand'),
        content: Text(
          'Are you sure you want to delete "${product.productName}"?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    context.read<ProductsBloc>().add(DeleteProduct(id: product.id));
  }

  Future<void> _showAddProductDialog(BuildContext context) async {
    final result = await showDialog<Map<String, String>>(
      context: context,
      builder: (context) {
        return AddItemDialog(
          title: "Add New Brand",
          fields: [
            AddItemField(
              key: "name",
              label: "Brand Name",
              hint: "Enter Brand Name",
              required: true,
            ),
            AddItemField(
              key: 'imageUrl',
              label: 'Image URL',
              hint: 'https://example.com/logo.png',
              keyboardType: TextInputType.url,
            ),
          ],
        );
      },
    );

    if (result == null || !mounted) return;
    context.read<ProductsBloc>().addBrand(
      name: result['name']!,
      imageUrl: result['imageUrl']!,
    );
  }
}
